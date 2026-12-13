--- https://github.com/ibhagwan/fzf-lua

local U = require("nightfall.utils")
local palette = require("nightfall.palette")

local M = {}

---@class NightfallFzfOptions: NightfallIntegrationOptions, NightfallPickerConfig

---@param c NightfallPalette
---@param o NightfallFzfOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local accent = palette.accent(c, flavor)
  local on_accent = palette.on_accent(c, flavor)
  local selection = c.bg_selection
  local sunken = U.background(c.bg_float, o.transparent)

  local styles = {
    bordered = {
      FzfLuaNormal = { link = "NormalFloat" },
      FzfLuaBorder = { link = "FloatBorder" },
      FzfLuaTitle = { fg = accent, bold = true },
      FzfLuaPreviewNormal = { link = "NormalFloat" },
      FzfLuaPreviewBorder = { link = "FloatBorder" },
      FzfLuaPreviewTitle = { fg = c.green, bold = true },
    },
    borderless = {
      FzfLuaNormal = { fg = c.fg, bg = sunken },
      FzfLuaBorder = { fg = sunken, bg = sunken },
      FzfLuaTitle = { fg = on_accent, bg = accent, bold = true },
      FzfLuaPreviewNormal = { fg = c.fg, bg = sunken },
      FzfLuaPreviewBorder = { fg = sunken, bg = sunken },
      FzfLuaPreviewTitle = { fg = on_accent, bg = c.green, bold = true },
    },
  }

  local style = styles[o.style or "bordered"]
  if not style then
    error(string.format("nightfall: unknown fzf style %q, expected 'bordered' or 'borderless'", o.style), 0)
  end

  return vim.tbl_extend("error", {
    -- The picker window
    FzfLuaCursor = { fg = c.bg, bg = c.fg },
    FzfLuaCursorLine = { bg = selection },
    FzfLuaCursorLineNr = { fg = accent, bg = selection, bold = true },
    FzfLuaSearch = { fg = on_accent, bg = c.gold, bold = true },
    FzfLuaScrollBorderEmpty = { fg = c.border },
    FzfLuaScrollBorderFull = { fg = accent },
    FzfLuaScrollFloatEmpty = { bg = c.bg_highlight },
    FzfLuaScrollFloatFull = { bg = c.border },

    -- Entries
    FzfLuaHeaderBind = { fg = c.rose },
    FzfLuaHeaderText = { fg = c.cyan },
    FzfLuaPathColNr = { fg = c.gray },
    FzfLuaPathLineNr = { fg = c.gray },
    FzfLuaDirPart = { fg = c.gray },
    FzfLuaFilePart = { fg = c.fg },
    FzfLuaBufName = { fg = c.fg },
    FzfLuaBufNr = { fg = c.gray },
    FzfLuaBufFlagCur = { fg = accent, bold = true },
    FzfLuaBufFlagAlt = { fg = c.teal },
    FzfLuaTabTitle = { fg = accent, bold = true },
    FzfLuaTabMarker = { fg = c.gold, bold = true },
    FzfLuaLiveSym = { fg = c.blue },

    -- The fzf process itself
    FzfLuaFzfNormal = { fg = c.fg },
    FzfLuaFzfQuery = { fg = c.fg },
    FzfLuaFzfMatch = { fg = accent, bold = true },
    FzfLuaFzfPointer = { fg = accent },
    FzfLuaFzfMarker = { fg = c.gold },
    FzfLuaFzfPrompt = { fg = accent },
    FzfLuaFzfInfo = { fg = c.gray },
    FzfLuaFzfCursorLine = { bg = selection },
    FzfLuaFzfHeader = { fg = c.sky },
    FzfLuaFzfGutter = { bg = sunken },
    FzfLuaFzfSeparator = { fg = U.vary_color(flavor)(c.border, { winter = c.border_muted }) },
    FzfLuaFzfScrollbar = { fg = c.border },
  }, style)
end

return M
