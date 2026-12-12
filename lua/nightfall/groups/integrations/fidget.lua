--- https://github.com/j-hui/fidget.nvim
---
--- Fidget ~
---
--- Fidget uses Neovim's standard highlights by default. To use Nightfall's
--- accent color and transparent background option, select `FidgetTitle` and
--- `FidgetTask` as shown below.
---
--- >lua
---   require("fidget").setup({
---     progress = {
---       display = {
---         group_style = "FidgetTitle",
---         icon_style = "FidgetTitle",
---         progress_style = "Question",
---         done_style = "OkMsg",
---       },
---     },
---     notification = {
---       configs = {
---         default = vim.tbl_extend("force", require("fidget.notification").default_config, {
---           group_style = "FidgetTitle",
---           icon_style = "FidgetTitle",
---         }),
---       },
---       window = {
---         normal_hl = "FidgetTask",
---         -- winblend = 0, -- Show the background when transparency is off.
---       },
---     },
---   })
--- <
---
--- With lazy.nvim, return these options from `opts = function()` so the
--- Fidget module is available.
---
--- If `default_integrations` is false, enable `integrations.fidget.enabled`
--- in your Nightfall setup. See |fidget-highlights| for Fidget's options.
---@tag nightfall-fidget
---@toc_entry Fidget

local U = require("nightfall.utils")
local palette = require("nightfall.palette")

local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
---@private
function M.get(c, o, flavor)
  return {
    FidgetTask = { fg = c.fg, bg = U.background(c.bg_float, o.transparent) },
    FidgetTitle = { fg = palette.accent(c, flavor), bold = true },
  }
end

return M
