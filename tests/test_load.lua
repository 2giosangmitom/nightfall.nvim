local expect = MiniTest.expect
local child = MiniTest.new_child_neovim()

local T = MiniTest.new_set({
  hooks = {
    pre_case = function()
      child.restart({ "-u", "scripts/minit.lua" })
      child.lua("vim.g.nightfall_no_cache = true")
    end,
    post_once = child.stop,
  },
})

T["flavor"] = MiniTest.new_set({
  parametrize = { { "nightfall" }, { "deeper-night" }, { "maron" }, { "winter" } },
})

T["flavor"]["loads through the colorscheme entry point"] = function(flavor)
  child.cmd("colorscheme " .. flavor)
  expect.equality(child.lua_get("vim.g.colors_name"), flavor)
  expect.equality(child.lua_get("vim.o.background"), flavor == "winter" and "light" or "dark")
  local colors = require("nightfall.palette").get(flavor)
  expect.equality(child.lua_get("vim.api.nvim_get_hl(0, { name = 'Normal' }).fg"), tonumber(colors.fg:sub(2), 16))
  expect.equality(child.lua_get("vim.g.terminal_color_0"), colors.black)
  expect.equality(child.lua_get("vim.g.terminal_color_15"), colors.white)
end

T["load"] = MiniTest.new_set()

T["load"]["supports setup and changing flavors"] = function()
  child.lua([[require("nightfall").setup({ transparent = true, color_overrides = { all = { fg = "#010203" } } })]])
  child.cmd("colorscheme winter")
  child.cmd("colorscheme nightfall")
  expect.equality(child.lua_get("vim.o.background"), "dark")
  expect.equality(child.lua_get("vim.api.nvim_get_hl(0, { name = 'Normal' }).fg"), 0x010203)
  expect.equality(child.lua_get("vim.api.nvim_get_hl(0, { name = 'Normal' }).bg"), vim.NIL)
end

T["load"]["detects lazy plugins without setup or loading the plugins"] = function()
  child.lua([[
    local deps = vim.fn.fnamemodify("deps", ":p")
    vim.opt.rtp:prepend(deps .. "lazy.nvim")
    require("lazy").setup({
      { "folke/flash.nvim", dir = deps .. "flash.nvim", name = "custom-flash", lazy = true },
      { dir = deps .. "mini.icons", lazy = true },
      { dir = deps .. "nvim-dap", lazy = true },
    }, {
      install = { missing = false },
      rocks = { enabled = false },
      performance = { rtp = { reset = false } },
    })
  ]])
  child.cmd("colorscheme nightfall")
  local function has(group)
    return child.lua_get(
      "not vim.tbl_isempty(vim.api.nvim_get_hl(0, { name = " .. vim.inspect(group) .. ", create = false }))"
    )
  end
  for _, group in ipairs({
    "FlashLabel",
    "MiniIconsBlue",
    "DapBreakpoint",
    "DiagnosticError",
    "@variable",
  }) do
    expect.equality(has(group), true, { fail_reason = group })
  end
  for _, group in ipairs({
    "NeoTreeNormal",
    "MiniTrailspace",
    "MiniTablineCurrent",
    "MiniFilesNormal",
    "DapUIType",
    "TreesitterContext",
  }) do
    expect.equality(has(group), false, { fail_reason = group })
  end
  expect.equality(child.lua_get("package.loaded.flash == nil and package.loaded.dap == nil"), true)
end

T["load"]["detects pckr plugins and respects explicit overrides"] = function()
  child.lua([[
    local deps = vim.fn.fnamemodify("deps", ":p")
    vim.opt.rtp:prepend(deps .. "pckr.nvim")
    local pckr = require("pckr")
    local cmd = require("pckr.loader.cmd")
    pckr.setup({ pack_dir = vim.fn.stdpath("data") .. "/pckr" })
    pckr.add({
      { deps .. "mini.nvim", cond = cmd("MiniTestLoadMini") },
      { deps .. "nvim-dap-ui", cond = cmd("MiniTestLoadDapUi") },
      { deps .. "flash.nvim", cond = cmd("MiniTestLoadFlash") },
    })
    assert(vim.wait(5000, function()
      local plugins = require("pckr.plugin").plugins_by_name
      return vim.iter(vim.tbl_values(plugins)):all(function(plugin)
        return vim.fn.isdirectory(plugin.install_path) == 1
      end)
    end))
    require("nightfall").setup({ integrations = {
      flash = { enabled = false },
      telescope = { enabled = true, style = "borderless" },
      mini = { icons = false },
    } })
  ]])
  local integrations = child.lua_get('require("nightfall.config").get().integrations')
  expect.equality(integrations.dap, { enabled = true, ui = true })
  local mini = vim.tbl_deep_extend(
    "force",
    require("nightfall.config").defaults.integrations.mini,
    { icons = { enabled = false } }
  )
  expect.equality(integrations.mini, mini)
  expect.equality(integrations.treesitter, { enabled = true, context = false })
  expect.equality(integrations.flash.enabled, false)
  expect.equality(integrations.telescope, { enabled = true, style = "borderless" })
  expect.equality(integrations.oil.enabled, false)

  child.lua('require("nightfall").setup({ auto_integrations = false })')
  expect.equality(child.lua_get('require("nightfall.config").get().integrations.oil.enabled'), true)
  child.lua(
    'require("nightfall").setup({ default_integrations = false, integrations = { flash = { enabled = true } } })'
  )
  expect.equality(child.lua_get('require("nightfall.config").get().integrations'), { flash = { enabled = true } })
end

T["load"]["detects vim.pack plugins and invalidates the cache when they change"] = function()
  child.lua([[
    local deps = vim.fn.fnamemodify("deps", ":p")
    local context = vim.uri_from_fname(deps .. "nvim-treesitter-context")
    local flash = vim.uri_from_fname(deps .. "flash.nvim")
    vim.pack.add({ context }, { confirm = false, load = false })
    local cache = require("nightfall.cache")
    local config = require("nightfall.config")
    vim.g.nightfall_no_cache = nil
    local before = cache.key("nightfall", config.get())
    assert(cache.get("nightfall", config.get()).highlights.TreesitterContext ~= nil)
    assert(cache.get("nightfall", config.get()).highlights.FlashLabel == nil)
    vim.pack.add({ flash }, { confirm = false, load = false })
    assert(before ~= cache.key("nightfall", config.get()))
    assert(cache.get("nightfall", config.get()).highlights.FlashLabel ~= nil)
    vim.pack.del({ "flash.nvim" }, { force = true })
    assert(cache.get("nightfall", config.get()).highlights.FlashLabel == nil)
    vim.pack.del({ "nvim-treesitter-context" }, { force = true })
  ]])
end

return T
