--- Snacks scratch highlights.
local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  return {
    SnacksScratchTitle = { link = "FloatTitle" },
  }
end

return M
