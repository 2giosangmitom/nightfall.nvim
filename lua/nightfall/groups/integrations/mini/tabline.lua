--- mini.tabline highlights.
local U = require("nightfall.utils")
local palette = require("nightfall.palette")
local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local accent = palette.accent(c, flavor)
  local on_accent = palette.on_accent(c, flavor)
  local float_bg = U.background(c.bg_statusline, o.transparent)
  local editor_bg = U.background(c.bg, o.transparent)
  return {
    MiniTablineCurrent = { fg = accent, bg = editor_bg, bold = true },
    MiniTablineFill = { bg = float_bg },
    MiniTablineHidden = { fg = c.gray, bg = float_bg },
    MiniTablineModifiedCurrent = { fg = c.gold, bg = editor_bg, bold = true },
    MiniTablineModifiedHidden = { fg = U.blend(c.gold, c.gray, 0.75), bg = float_bg },
    MiniTablineModifiedVisible = { fg = c.gold, bg = float_bg },
    MiniTablineTabpagesection = { fg = on_accent, bg = accent, bold = true },
    MiniTablineTrunc = { link = "MiniTablineHidden" },
    MiniTablineVisible = { fg = c.silver, bg = float_bg },
  }
end

return M
