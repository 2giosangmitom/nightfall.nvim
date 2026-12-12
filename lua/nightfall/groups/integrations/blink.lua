--- https://github.com/Saghen/blink.cmp

local kinds = require("nightfall.groups.kinds")

local U = require("nightfall.utils")
local palette = require("nightfall.palette")

local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local accent = palette.accent(c, flavor)
  local menu_bg = U.background(c.bg_popup, o.transparent)

  return vim.tbl_extend("error", {
    -- Menu
    BlinkCmpMenu = { fg = c.silver, bg = menu_bg },
    BlinkCmpMenuBorder = { fg = c.border, bg = menu_bg },
    BlinkCmpMenuSelection = { link = "PmenuSel" },
    BlinkCmpScrollBarThumb = { bg = c.border },
    BlinkCmpScrollBarGutter = { link = "PmenuSbar" },

    -- Entries
    BlinkCmpLabel = { fg = c.silver },
    BlinkCmpLabelDeprecated = { fg = c.gray, strikethrough = true },
    BlinkCmpLabelMatch = { fg = c.sky, bold = true },
    BlinkCmpLabelDetail = { fg = c.gray },
    BlinkCmpLabelDescription = { fg = c.gray },
    BlinkCmpKind = { fg = accent },
    BlinkCmpSource = { fg = c.gray, italic = true },
    BlinkCmpGhostText = { fg = c.gray, italic = true },

    -- Documentation
    BlinkCmpDoc = { fg = c.fg, bg = menu_bg },
    BlinkCmpDocBorder = { fg = c.border, bg = menu_bg },
    BlinkCmpDocSeparator = { fg = c.border, bg = menu_bg },
    BlinkCmpDocCursorLine = { bg = c.bg_highlight },

    -- Signature help
    BlinkCmpSignatureHelp = { fg = c.fg, bg = menu_bg },
    BlinkCmpSignatureHelpBorder = { fg = c.border, bg = menu_bg },
    BlinkCmpSignatureHelpActiveParameter = { fg = accent, bold = true },
  }, kinds.groups(c, flavor, "BlinkCmpKind"))
end

return M
