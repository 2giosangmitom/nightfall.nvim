--- Cache compiled themes across Neovim sessions.
--- Set `vim.g.nightfall_no_cache` to skip the cache while developing.
---@tag nightfall-cache

local M = {}

local DIR = vim.fs.joinpath(vim.fn.stdpath("cache"), "nightfall")

-- Use an absolute path so changing the working directory does not affect the cache.
local SOURCE_DIR =
  vim.fn.fnamemodify(vim.fs.dirname(vim.fs.dirname(vim.fs.normalize(debug.getinfo(1, "S").source:sub(2)))), ":p")

--- Use the newest source modification time to invalidate stale themes.
---@return string
---@private
function M.fingerprint()
  local newest = 0

  for name, kind in vim.fs.dir(SOURCE_DIR, { depth = 8 }) do
    if kind == "file" then
      local stat = vim.uv.fs_stat(vim.fs.joinpath(SOURCE_DIR, name))
      -- Seconds alone are too coarse for edits made in quick succession.
      local mtime = stat and (stat.mtime.sec + stat.mtime.nsec * 1e-9) or 0
      newest = math.max(newest, mtime)
    end
  end

  return string.format("%.9f", newest)
end

--- Resolve override functions once so the cache key and theme use the same values.
---@param flavor NightfallFlavor
---@param options NightfallOptions
---@param sources? string Source fingerprint. Defaults to |nightfall.cache.fingerprint()|.
---@return string, NightfallOptions
local function key_and_options(flavor, options, sources)
  local colors = require("nightfall.palette").resolve(flavor, options)
  local overrides = require("nightfall.theme").overrides(colors, options, flavor)
  local opts = vim.tbl_extend("force", options, { highlight_overrides = { all = overrides } })
  local key = vim.fn.sha256(vim.inspect({ flavor = flavor, sources = sources or M.fingerprint(), options = opts }))
  return key, opts
end

---@param flavor NightfallFlavor
---@param options NightfallOptions
---@param sources? string
---@return string
function M.key(flavor, options, sources)
  local key = key_and_options(flavor, options, sources)
  return key
end

---@param flavor NightfallFlavor
---@return string
---@private
local function path_for(flavor) return vim.fs.joinpath(DIR, flavor) end

--- Read a compiled theme, if one is there and still matches `key`.
---@param flavor NightfallFlavor
---@param key string
---@return NightfallTheme|nil
---@private
local function read(flavor, key)
  local chunk = loadfile(path_for(flavor))
  if not chunk then return nil end

  local ok, compiled = pcall(chunk)
  if not ok or type(compiled) ~= "table" or compiled.key ~= key then return nil end

  return compiled.theme
end

--- Write a compiled theme, ignoring any failure to do so.
---@param flavor NightfallFlavor
---@param key string
---@param theme NightfallTheme
---@private
local function write(flavor, key, theme)
  -- Copy shared tables separately so vim.inspect emits valid Lua.
  local source = string.format("return { key = %q, theme = %s }", key, vim.inspect(vim.deepcopy(theme, true)))
  local chunk = load(source, "@nightfall." .. flavor)
  if not chunk then return end

  vim.fn.mkdir(DIR, "p")

  local file = io.open(path_for(flavor), "wb")
  if not file then return end

  file:write(string.dump(chunk))
  file:close()
end

---@param flavor NightfallFlavor
---@param opts NightfallOptions
---@return NightfallTheme
function M.get(flavor, opts)
  if vim.g.nightfall_no_cache then return require("nightfall.theme").build(flavor, opts) end

  local key, resolved = key_and_options(flavor, opts)
  local cached = read(flavor, key)
  if cached then return cached end

  local theme = require("nightfall.theme").build(flavor, resolved)
  pcall(write, flavor, key, theme)

  return theme
end

---@private
function M.clear() vim.fn.delete(DIR, "rf") end

return M
