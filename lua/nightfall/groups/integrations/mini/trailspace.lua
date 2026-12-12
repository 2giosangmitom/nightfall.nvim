--- mini.trailspace highlights.
local U = require("nightfall.utils")
local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor) return { MiniTrailspace = { bg = U.blend(c.red, c.bg, 0.5) } } end

return M
