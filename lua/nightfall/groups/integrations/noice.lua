--- https://github.com/folke/noice.nvim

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
    NoiceCmdline = { fg = c.fg, bg = float_bg },
    NoiceCmdlineIcon = { fg = accent },
    NoiceCmdlineIconSearch = { fg = c.gold },
    NoiceCmdlineIconFilter = { fg = c.teal },
    NoiceCmdlineIconLua = { fg = c.blue },
    NoiceCmdlineIconHelp = { fg = c.green },
    NoiceCmdlinePopup = { link = "NormalFloat" },
    NoiceCmdlinePopupBorder = { link = "FloatBorder" },
    NoiceCmdlinePopupBorderSearch = { fg = c.gold },
    NoiceCmdlinePopupTitle = { link = "FloatTitle" },
    NoiceCmdlinePrompt = { fg = accent, bold = true },

    NoicePopup = { link = "NormalFloat" },
    NoicePopupBorder = { link = "FloatBorder" },
    NoicePopupmenu = { link = "Pmenu" },
    NoicePopupmenuBorder = { link = "PmenuBorder" },
    NoicePopupmenuMatch = { link = "PmenuMatch" },
    NoicePopupmenuSelected = { link = "PmenuSel" },

    NoiceConfirm = { link = "NormalFloat" },
    NoiceConfirmBorder = { link = "FloatBorder" },
    NoiceMini = { fg = c.gray, bg = float_bg },
    NoiceScrollbar = { bg = c.surface },
    NoiceScrollbarThumb = { bg = c.border },
    NoiceSplit = { link = "NormalFloat" },
    NoiceSplitBorder = { link = "FloatBorder" },
    NoiceVirtualText = { fg = c.gray, italic = true },

    NoiceLspProgressSpinner = { fg = accent },
    NoiceLspProgressTitle = { fg = c.gray },
    NoiceLspProgressClient = { fg = c.cyan, bold = true },

    NoiceFormatProgressDone = { fg = palette.on_accent(c, flavor), bg = c.green },
    NoiceFormatProgressTodo = { fg = c.silver, bg = c.surface },
    NoiceFormatEvent = { fg = c.gray },
    NoiceFormatKind = { fg = c.subtle },
    NoiceFormatDate = { fg = c.subtle },
    NoiceFormatLevelDebug = { fg = c.gray },
    NoiceFormatLevelError = { fg = c.error },
    NoiceFormatLevelInfo = { fg = c.info },
    NoiceFormatLevelOff = { fg = c.subtle },
    NoiceFormatLevelTrace = { fg = c.lavender },
    NoiceFormatLevelWarn = { fg = c.warning },
  }
end

return M
