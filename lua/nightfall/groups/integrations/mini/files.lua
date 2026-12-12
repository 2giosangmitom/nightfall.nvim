--- mini.files highlights.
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
  local float_bg = U.background(c.bg_float, o.transparent)
  local normal = { link = "NormalFloat" }
  local border = { link = "FloatBorder" }
  local title = { link = "FloatTitle" }
  if o.style == "borderless" then
    normal = { fg = c.fg, bg = float_bg }
    border = { fg = float_bg, bg = float_bg }
    title = { fg = c.silver, bg = float_bg, bold = true }
  elseif o.style ~= nil and o.style ~= "bordered" then
    error(string.format("nightfall: unknown mini.files style %q, expected 'bordered' or 'borderless'", o.style), 0)
  end
  return {
    MiniFilesBorder = border,
    MiniFilesBorderModified = { fg = c.gold, bg = float_bg },
    MiniFilesCursorLine = { bg = c.bg_selection },
    MiniFilesDirectory = { link = "Directory" },
    MiniFilesFile = { fg = c.fg },
    MiniFilesNormal = normal,
    MiniFilesTitle = title,
    MiniFilesTitleFocused = { fg = on_accent, bg = accent, bold = true },
  }
end

return M
