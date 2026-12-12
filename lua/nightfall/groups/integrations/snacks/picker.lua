--- Picker highlights.
local U = require("nightfall.utils")
local palette = require("nightfall.palette")
local M = {}

---@param c NightfallPalette
---@param o NightfallModulePickerOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local accent = palette.accent(c, flavor)
  local on_accent = palette.on_accent(c, flavor)
  local sunken = U.background(c.bg_float, o.transparent)
  local prompt_bg = U.background(c.bg_prompt, o.transparent)

  local styles = {
    bordered = {
      SnacksPicker = { link = "NormalFloat" },
      SnacksPickerBorder = { link = "FloatBorder" },
      SnacksPickerTitle = { fg = accent, bold = true },
      SnacksPickerInput = { link = "NormalFloat" },
      SnacksPickerInputBorder = { link = "FloatBorder" },
      SnacksPickerListTitle = { fg = c.teal, bold = true },
      SnacksPickerPreviewTitle = { fg = c.green, bold = true },
    },
    borderless = {
      SnacksPicker = { fg = c.fg, bg = sunken },
      SnacksPickerBorder = { fg = sunken, bg = sunken },
      SnacksPickerTitle = { fg = on_accent, bg = accent, bold = true },
      SnacksPickerInput = { fg = c.fg, bg = prompt_bg },
      SnacksPickerInputBorder = { fg = prompt_bg, bg = prompt_bg },
      SnacksPickerListTitle = { fg = on_accent, bg = c.teal, bold = true },
      SnacksPickerPreviewTitle = { fg = on_accent, bg = c.green, bold = true },
    },
  }

  local style = styles[o.style or "bordered"]
  if not style then
    error(string.format("nightfall: unknown snacks style %q, expected 'bordered' or 'borderless'", o.style), 0)
  end

  return vim.tbl_extend("error", {
    SnacksPickerInputTitle = { link = "SnacksPickerTitle" },
    SnacksPickerList = { link = "SnacksPicker" },
    SnacksPickerListBorder = { link = "SnacksPickerBorder" },
    SnacksPickerPreview = { link = "SnacksPicker" },
    SnacksPickerPreviewBorder = { link = "SnacksPickerBorder" },
    SnacksPickerBox = { link = "SnacksPicker" },
    SnacksPickerBoxBorder = { link = "SnacksPickerBorder" },
    SnacksPickerBoxTitle = { link = "SnacksPickerTitle" },
    SnacksPickerPreviewCursorLine = { link = "CursorLine" },
    SnacksPickerTotals = { fg = c.gray },
    SnacksPickerPrompt = { fg = accent },
    SnacksPickerListCursorLine = { bg = c.bg_selection },
    SnacksPickerMatch = { fg = accent, bold = true },
    SnacksPickerSelected = { fg = c.teal },
    SnacksPickerIdx = { fg = c.subtle },
    SnacksPickerToggle = { fg = on_accent, bg = c.teal },
    SnacksPickerInputSearch = { fg = accent, bold = true },
    SnacksPickerDirectory = { fg = accent },
    SnacksPickerDimmed = { fg = c.gray },
    SnacksPickerDir = { fg = c.gray },
    SnacksPickerFile = { fg = c.fg },
    SnacksPickerPathHidden = { fg = c.subtle },
    SnacksPickerPathIgnored = { fg = c.subtle },
    SnacksPickerTree = { fg = c.border_muted },
    SnacksPickerGitStatus = { fg = c.sky },
    SnacksPickerGitStatusCopied = { fg = c.lavender },
    SnacksPickerGitStatusStaged = { fg = c.teal },
    SnacksPickerGitStatusUnmerged = { fg = c.red, bold = true },
    SnacksPickerGitStatusAdded = { fg = c.green },
    SnacksPickerGitStatusModified = { fg = c.yellow },
    SnacksPickerGitStatusDeleted = { fg = c.red },
    SnacksPickerGitStatusRenamed = { fg = c.sky },
    SnacksPickerGitStatusUntracked = { fg = c.lavender },
    SnacksPickerGitStatusIgnored = { fg = c.subtle },
  }, style)
end

return M
