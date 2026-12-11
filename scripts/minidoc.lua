-- Regenerate doc/nightfall.txt with `mise run docs`.

local minidoc = require("mini.doc")
if _G.MiniDoc == nil then minidoc.setup() end

--- Help sections in display order.
local input = {
  { path = "lua/nightfall/init.lua", module = "nightfall" },
  { path = "lua/nightfall/config.lua", module = "nightfall.config" },
  { path = "lua/nightfall/palette.lua", module = "nightfall.palette" },
  { path = "lua/nightfall/color.lua", module = "nightfall.color" },
  { path = "lua/nightfall/theme.lua", module = "nightfall.theme" },
  { path = "lua/nightfall/lualine.lua", module = "nightfall.lualine" },
  { path = "lua/nightfall/groups/integrations/fidget.lua", module = "nightfall.groups.integrations.fidget" },
}

--- Module name to use for each absolute source path.
local modules = {}
for _, entry in ipairs(input) do
  modules[vim.fn.fnamemodify(entry.path, ":p")] = entry.module
end

--- Align to 78 columns, excluding concealed help markers.
---@param line string
---@param how "right"|"center"
---@return string
local function align(line, how)
  local _, concealed = line:gsub("[*|`]", "")
  local padding = math.max(0, 78 - (vim.fn.strdisplaywidth(line) - concealed))
  if how == "center" then padding = math.floor(0.5 * padding) end

  return string.rep(" ", padding) .. line
end

--- Replace `M` in help tags and signatures with the module name.
---@param file table A mini.doc file structure.
local function name_module(file)
  local module = modules[vim.fn.fnamemodify(file.info.path, ":p")]
  if not module then return end

  for _, block in ipairs(file) do
    for _, section in ipairs(block) do
      -- mini.doc aligns these two sections, so a longer name needs realigning.
      local realign = ({ ["@tag"] = "right", ["@signature"] = "center" })[section.info.id]

      for index, line in ipairs(section) do
        -- Match tag and signature markers to leave prose intact.
        local renamed = line:gsub("([*`])M%.", "%1" .. module .. ".")
        if realign then renamed = vim.trim(renamed) end

        section[index] = realign and align(renamed, realign) or renamed
      end
    end
  end
end

local hooks = vim.deepcopy(MiniDoc.default_hooks)
local default_file_hook = hooks.file

-- Keep named type aliases in signatures instead of expanding their unions.
hooks.sections["@alias"] = function(section) section:clear_lines() end

hooks.file = function(file)
  name_module(file)
  default_file_hook(file)
end

MiniDoc.generate(vim.tbl_map(function(entry) return entry.path end, input), "doc/nightfall.txt", { hooks = hooks })
