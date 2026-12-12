--- https://github.com/SmiteshP/nvim-navic

local kinds = require("nightfall.groups.kinds")

local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local result = {
    NavicText = { fg = c.fg },
    NavicSeparator = { fg = c.border },
  }
  for name, color in pairs(kinds.symbol_colors(c, flavor)) do
    result["NavicIcons" .. name] = { fg = color }
  end
  return result
end

return M
