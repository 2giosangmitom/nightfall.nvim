--- Notification severity decorations.
local U = require("nightfall.utils")
local palette = require("nightfall.palette")
local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local float_bg = U.background(c.bg_float, o.transparent)
  local result = {
    SnacksNotifierHistory = { fg = c.fg, bg = float_bg },
    SnacksNotifierHistoryDateTime = { fg = c.subtle },
    SnacksNotifierHistoryTitle = { fg = palette.accent(c, flavor), bold = true },
  }
  for level, fg in pairs({ Error = c.error, Warn = c.warning, Info = c.info, Debug = c.gray, Trace = c.lavender }) do
    result["SnacksNotifier" .. level] = { fg = c.fg, bg = float_bg }
    result["SnacksNotifierBorder" .. level] = { fg = fg, bg = float_bg }
    result["SnacksNotifierIcon" .. level] = { fg = fg }
    result["SnacksNotifierTitle" .. level] = { fg = fg, bold = true }
    result["SnacksNotifierFooter" .. level] = { fg = c.gray }
  end
  return result
end

return M
