--- Snacks debug highlights.
local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  return {
    SnacksDebugIndent = { fg = c.border_muted },
    SnacksDebugPrint = { fg = c.gray },
  }
end

return M
