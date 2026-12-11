--- https://github.com/j-hui/fidget.nvim
---
--- Fidget ~
---
--- Current versions of fidget.nvim use standard Neovim highlight groups by
--- default. To use Nightfall's `FidgetTask` and `FidgetTitle` groups, select
--- them in your Fidget configuration. `FidgetTask` respects `transparent`,
--- and `FidgetTitle` uses the current flavor's accent. The highlights follow
--- flavor changes through |:colorscheme|.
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
--- With lazy.nvim, return the options table above from `opts = function()`
--- instead of evaluating it in the plugin spec. This ensures that
--- `require("fidget.notification")` runs after Fidget has loaded.
---
--- If `default_integrations` is false, enable `integrations.fidget.enabled`
--- in your Nightfall setup. See |fidget-highlights| for Fidget's options.
---@tag nightfall-fidget
---@toc_entry Fidget

local U = require("nightfall.color")
local palette = require("nightfall.palette")

local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
---@private
function M.get(c, o, flavor)
  return {
    FidgetTask = { fg = c.fg, bg = U.background(c.bg_dim, o.transparent) },
    FidgetTitle = { fg = palette.accent(c, flavor), bold = true },
  }
end

return M
