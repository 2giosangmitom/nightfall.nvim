--- mini.hipatterns highlights.
local palette = require("nightfall.palette")
local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local on_accent = palette.on_accent(c, flavor)
  return {
    MiniHipatternsFixme = { fg = on_accent, bg = c.red, bold = true },
    MiniHipatternsHack = { fg = on_accent, bg = c.yellow, bold = true },
    MiniHipatternsNote = { fg = on_accent, bg = c.teal, bold = true },
    MiniHipatternsTodo = { fg = on_accent, bg = c.sky, bold = true },
  }
end

return M
