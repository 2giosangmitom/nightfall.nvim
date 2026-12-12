--- https://github.com/folke/trouble.nvim

local U = require("nightfall.utils")
local palette = require("nightfall.palette")

local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local accent = palette.accent(c, flavor)
  local bg = U.background(c.bg_sidebar, o.transparent)

  return {
    TroubleNormal = { fg = c.fg, bg = bg },
    TroubleNormalNC = { fg = c.fg, bg = bg },
    TroubleText = { fg = c.fg },
    TroubleCount = { fg = accent, bg = c.surface, bold = true },
    TroubleSource = { fg = c.subtle, italic = true },
    TroublePos = { fg = c.gray },
    TroubleCode = { fg = c.subtle },
    TroubleFilename = { fg = c.fg },
    TroubleBasename = { fg = c.fg, bold = true },
    TroubleDirectory = { fg = c.gray },
    TroubleIconDirectory = { fg = accent },
    TroubleIconFile = { fg = c.silver },
    TroubleIndent = { fg = c.border_muted },
    TroubleIndentFoldClosed = { fg = accent },
    TroubleIndentFoldOpen = { fg = c.gray },
    TroubleIndentTop = { link = "TroubleIndent" },
    TroubleIndentMiddle = { link = "TroubleIndent" },
    TroubleIndentLast = { link = "TroubleIndent" },
    TroubleIndentWs = { link = "TroubleIndent" },
    TroublePreview = { bg = c.overlay },
  }
end

return M
