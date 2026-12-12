local expect = MiniTest.expect
local cache = require("nightfall.cache")
local config = require("nightfall.config")

local cache_file = vim.fs.joinpath(vim.fn.stdpath("cache"), "nightfall", "nightfall")
local function get() return cache.get("nightfall", config.get()) end

local T = MiniTest.new_set({
  hooks = {
    post_case = function()
      vim.g.nightfall_no_cache = nil
      config.setup({})
      cache.clear()
    end,
  },
})

T["writes and reuses the compiled theme"] = function()
  local built = get()
  local timestamp = os.time() - 60
  assert(vim.uv.fs_utime(cache_file, timestamp, timestamp))

  expect.equality(get(), built)
  expect.equality(assert(vim.uv.fs_stat(cache_file)).mtime.sec, timestamp)
end

T["rebuilds when options change"] = function()
  get()
  config.setup({ color_overrides = { all = { bg = "#112233" } } })
  expect.equality(get().highlights.Normal.bg, "#112233")
end

T["rebuilds when a highlight callback returns different colors"] = function()
  local calls = 0
  config.setup({
    highlight_overrides = {
      all = function()
        calls = calls + 1
        return { Normal = { bg = string.format("#%06x", calls) } }
      end,
    },
  })

  expect.equality(get().highlights.Normal.bg, "#000001")
  expect.equality(get().highlights.Normal.bg, "#000002")
  expect.equality(calls, 2)
end

T["rebuilds a corrupt cache file"] = function()
  local built = get()
  vim.fn.writefile({ "this is not lua bytecode" }, cache_file)

  expect.equality(get(), built)
  expect.equality(assert(loadfile(cache_file))().theme, built)
end

T["skips the cache when disabled"] = function()
  vim.g.nightfall_no_cache = true
  get()
  expect.equality(vim.fn.filereadable(cache_file), 0)
end

return T
