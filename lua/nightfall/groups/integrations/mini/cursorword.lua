--- mini.cursorword highlights.
local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  return {
    MiniCursorword = { bg = c.overlay },
    MiniCursorwordCurrent = { bg = c.overlay },
  }
end

return M
