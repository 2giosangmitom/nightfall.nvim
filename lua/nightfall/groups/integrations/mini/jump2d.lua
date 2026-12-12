--- mini.jump2d highlights.
local U = require("nightfall.utils")
local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local float_bg = U.background(c.bg_float, o.transparent)
  return {
    MiniJump2dDim = { fg = c.subtle },
    MiniJump2dSpot = { fg = c.pink, bold = true, nocombine = true },
    MiniJump2dSpotAhead = { fg = c.cyan, bg = float_bg, nocombine = true },
    MiniJump2dSpotUnique = { fg = c.gold, bold = true, nocombine = true },
  }
end

return M
