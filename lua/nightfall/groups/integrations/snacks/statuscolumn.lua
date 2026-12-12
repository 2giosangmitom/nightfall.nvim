--- Snacks statuscolumn highlights.
local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  return {
    SnacksStatusColumnMark = { fg = c.gold },
  }
end

return M
