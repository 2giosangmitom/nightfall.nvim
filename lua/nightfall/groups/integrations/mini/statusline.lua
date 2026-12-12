--- mini.statusline highlights.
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
  return {
    MiniStatuslineDevinfo = { fg = c.silver, bg = c.surface },
    MiniStatuslineFileinfo = { fg = c.silver, bg = c.surface },
    MiniStatuslineFilename = { fg = c.gray, bg = c.bg_alt },
    MiniStatuslineInactive = { fg = c.subtle, bg = float_bg },
    MiniStatuslineModeCommand = { fg = on_accent, bg = c.gold, bold = true },
    MiniStatuslineModeInsert = { fg = on_accent, bg = c.green, bold = true },
    MiniStatuslineModeNormal = { fg = on_accent, bg = accent, bold = true },
    MiniStatuslineModeOther = { fg = on_accent, bg = c.teal, bold = true },
    MiniStatuslineModeReplace = { fg = on_accent, bg = c.coral, bold = true },
    MiniStatuslineModeVisual = { fg = on_accent, bg = c.pink, bold = true },
  }
end

return M
