--- https://github.com/lukas-reineke/indent-blankline.nvim

local palette = require("nightfall.palette")

local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  return {
    IblIndent = { fg = c.border_muted },
    IblWhitespace = { fg = c.border_muted },
    IblScope = { fg = palette.accent(c, flavor) },
  }
end

return M
