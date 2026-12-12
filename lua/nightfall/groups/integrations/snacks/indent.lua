--- Indent guides.
local palette = require("nightfall.palette")
local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local accent = palette.accent(c, flavor)
  return {
    SnacksIndent = { fg = c.border_muted },
    SnacksIndentBlank = { fg = c.border_muted },
    SnacksIndentScope = { fg = accent },
    SnacksIndentChunk = { fg = accent },
  }
end

return M
