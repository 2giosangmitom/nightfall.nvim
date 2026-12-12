--- https://github.com/goolord/alpha-nvim

local utils = require("nightfall.utils")
local palette = require("nightfall.palette")

local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local vary_color = utils.vary_color(flavor)
  local accent = palette.accent(c, flavor)

  return {
    AlphaHeader = { fg = accent, bold = true },
    AlphaHeaderLabel = { fg = c.gold },
    AlphaButtons = { fg = c.fg },
    AlphaShortcut = { fg = vary_color(c.yellow, { ["deeper-night"] = c.pink, maron = c.cyan }) },
    AlphaFooter = { fg = c.gray, italic = true },
  }
end

return M
