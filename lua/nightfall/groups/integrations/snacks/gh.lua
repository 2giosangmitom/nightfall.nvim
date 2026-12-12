--- Snacks gh highlights.
local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  return {
    SnacksGhGreen = { fg = c.green },
    SnacksGhPurple = { fg = c.purple },
    SnacksGhGray = { fg = c.gray },
    SnacksGhRed = { fg = c.red },
  }
end

return M
