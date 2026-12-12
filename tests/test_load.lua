local expect = MiniTest.expect
local child = MiniTest.new_child_neovim()

local T = MiniTest.new_set({
  hooks = {
    pre_case = function() child.restart({ "-u", "scripts/minit.lua" }) end,
    post_once = child.stop,
  },
})

T["detects lazy.nvim plugins before they load"] = function()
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

  expect.equality(has("FlashLabel"), true)
  expect.equality(has("MiniIconsBlue"), true)
  expect.equality(has("DapBreakpoint"), true)
  expect.equality(has("DiagnosticError"), true)
  expect.equality(has("DapUIType"), false)
  expect.equality(child.lua_get("package.loaded.flash == nil and package.loaded.dap == nil"), true)
end

T["detects pckr.nvim plugins and respects explicit integration settings"] = function()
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
      telescope = { enabled = true },
      mini = { icons = false },
    } })
  ]])

  local integrations = child.lua_get('require("nightfall.config").get().integrations')
  expect.equality(integrations.dap, { enabled = true, ui = true })
  expect.equality(integrations.mini.files.enabled, true)
  expect.equality(integrations.mini.icons.enabled, false)
  expect.equality(integrations.flash.enabled, false)
  expect.equality(integrations.telescope.enabled, true)
  expect.equality(integrations.oil.enabled, false)

  child.lua('require("nightfall").setup({ auto_integrations = false })')
  expect.equality(child.lua_get('require("nightfall.config").get().integrations.oil.enabled'), true)
end

T["detects vim.pack changes when loading a cached theme"] = function()
  child.lua([[
    local deps = vim.fn.fnamemodify("deps", ":p")
    local context = vim.uri_from_fname(deps .. "nvim-treesitter-context")
    local flash = vim.uri_from_fname(deps .. "flash.nvim")
    local cache = require("nightfall.cache")
    local config = require("nightfall.config")
    local function highlights() return cache.get("nightfall", config.get()).highlights end

    vim.pack.add({ context }, { confirm = false, load = false })
    assert(highlights().TreesitterContext ~= nil)
    assert(highlights().FlashLabel == nil)

    vim.pack.add({ flash }, { confirm = false, load = false })
    assert(highlights().FlashLabel ~= nil)
    vim.pack.del({ "flash.nvim" }, { force = true })
    assert(highlights().FlashLabel == nil)
  ]])
end

return T
