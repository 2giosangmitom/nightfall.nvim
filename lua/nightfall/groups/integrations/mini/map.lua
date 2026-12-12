--- mini.map highlights.
local palette = require("nightfall.palette")
local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local accent = palette.accent(c, flavor)
  return {
    MiniMapNormal = { link = "NormalFloat" },
    MiniMapSymbolCount = { fg = c.gray },
    MiniMapSymbolLine = { fg = accent },
    MiniMapSymbolView = { fg = c.border },
  }
end

return M
