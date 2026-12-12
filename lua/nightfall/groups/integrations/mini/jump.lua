--- mini.jump highlights.
local palette = require("nightfall.palette")
local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local on_accent = palette.on_accent(c, flavor)
  return {
    MiniJump = { fg = on_accent, bg = c.gold, bold = true },
  }
end

return M
