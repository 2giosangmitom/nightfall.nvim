--- mini.pick highlights.
local U = require("nightfall.utils")
local palette = require("nightfall.palette")
local M = {}

---@param c NightfallPalette
---@param o NightfallModulePickerOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local accent = palette.accent(c, flavor)
  local float_bg = U.background(c.bg_float, o.transparent)
  local normal = { link = "NormalFloat" }
  local border = { link = "FloatBorder" }
  local title = { fg = accent, bg = float_bg }
  if o.style == "borderless" then
    normal = { fg = c.fg, bg = float_bg }
    border = { fg = float_bg, bg = float_bg }
    title = { fg = palette.on_accent(c, flavor), bg = accent, bold = true }
  elseif o.style ~= nil and o.style ~= "bordered" then
    error(string.format("nightfall: unknown mini.pick style %q, expected 'bordered' or 'borderless'", o.style), 0)
  end
  return {
    MiniPickBorder = border,
    MiniPickBorderBusy = { fg = c.gold, bg = float_bg },
    MiniPickBorderText = title,
    MiniPickCursor = { blend = 100, nocombine = true },
    MiniPickHeader = { fg = c.cyan },
    MiniPickIconDirectory = { link = "Directory" },
    MiniPickIconFile = { fg = c.silver },
    MiniPickMatchCurrent = { bg = c.bg_selection },
    MiniPickMatchMarked = { fg = c.teal, bg = c.bg_alt },
    MiniPickMatchRanges = { fg = accent, bold = true },
    MiniPickNormal = normal,
    MiniPickPreviewLine = { bg = c.overlay },
    MiniPickPreviewRegion = { link = "IncSearch" },
    MiniPickPromptCaret = { link = "MiniPickPrompt" },
    MiniPickPromptPrefix = { link = "MiniPickPrompt" },
    MiniPickPrompt = { fg = accent, bg = float_bg, bold = true },
  }
end

return M
