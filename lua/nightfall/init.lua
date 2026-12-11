--- A Dracula-inspired colorscheme for Neovim.
---
--- MIT License Copyright (c) 2024 Vo Quang Chien
---
--- Select a flavor with `:colorscheme`:
---
--- - `nightfall`
--- - `deeper-night`
--- - `maron`
--- - `winter`
---
--- See |nightfall-config| to customize the colorscheme.
--- See `extras/` for Alacritty, bottom, kitty, lazygit, niri, Noctalia and yazi.
---
--- Cache ~
---
--- Compiled themes are cached between Neovim sessions and rebuilt when
--- the source or options change. To bypass the cache while developing:
--- >lua
---   vim.g.nightfall_no_cache = true
--- <
---@tag nightfall.nvim
---@toc_entry Introduction

--- Table of contents
---@toc

local cache = require("nightfall.cache")
local config = require("nightfall.config")
local palette = require("nightfall.palette")

local M = {}

--- Available flavor names.
---@type NightfallFlavor[]
M.flavors = palette.flavors

--- Optional. Call before `:colorscheme` to customize the defaults.
---@param opts? NightfallOptions
function M.setup(opts) config.setup(opts) end

--- Load a colorscheme.
---@param flavor? NightfallFlavor Defaults to `"nightfall"`.
function M.load(flavor)
  flavor = flavor or "nightfall"

  local opts = config.get()
  local theme = cache.get(flavor, opts)

  if vim.g.colors_name then vim.cmd("highlight clear") end
  vim.g.colors_name = flavor
  vim.o.background = flavor == "winter" and "light" or "dark"

  for group, spec in pairs(theme.highlights) do
    vim.api.nvim_set_hl(0, group, spec)
  end

  for name, color in pairs(theme.terminal) do
    vim.g[name] = color
  end
end

return M
