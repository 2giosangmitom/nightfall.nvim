--- mini.completion highlights.
local palette = require("nightfall.palette")
local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local accent = palette.accent(c, flavor)
  return {
    MiniCompletionActiveParameter = { fg = accent, bold = true },
    MiniCompletionInfoBorderOutdated = { fg = c.gray },
  }
end

return M
