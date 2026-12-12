--- Snacks profiler highlights.
local palette = require("nightfall.palette")
local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local accent = palette.accent(c, flavor)
  local on_accent = palette.on_accent(c, flavor)
  return {
    SnacksProfilerBadge = { fg = on_accent, bg = accent },
    SnacksProfilerIcon = { fg = accent },
  }
end

return M
