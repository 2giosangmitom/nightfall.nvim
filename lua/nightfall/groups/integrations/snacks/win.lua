--- Snacks win highlights.
local U = require("nightfall.utils")
local palette = require("nightfall.palette")
local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local accent = palette.accent(c, flavor)
  local float_bg = U.background(c.bg_float, o.transparent)
  return {
    SnacksNormal = { link = "NormalFloat" },
    SnacksNormalNC = { link = "NormalFloat" },
    SnacksWinBar = { fg = accent, bg = float_bg, bold = true },
    SnacksWinBarNC = { fg = c.gray, bg = float_bg },
    SnacksBackdrop = { bg = c.black },
    SnacksTitle = { link = "FloatTitle" },
    SnacksFooter = { link = "FloatFooter" },
    SnacksFooterDesc = { fg = c.gray },
    SnacksFooterKey = { fg = accent, bold = true },
    SnacksWinKey = { fg = accent, bold = true },
    SnacksWinKeySep = { fg = c.gray },
    SnacksWinKeyDesc = { fg = c.fg },
    SnacksWinSeparator = { link = "WinSeparator" },
  }
end

return M
