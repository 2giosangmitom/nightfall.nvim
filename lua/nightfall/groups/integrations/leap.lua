--- https://codeberg.org/andyg/leap.nvim

local utils = require("nightfall.utils")
local palette = require("nightfall.palette")

local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local vary_color = utils.vary_color(flavor)
  local on_accent = palette.on_accent(c, flavor)

  return {
    LeapMatch = { fg = on_accent, bg = vary_color(c.sky, { nightfall = c.cyan }), bold = true },
    LeapLabel = { fg = on_accent, bg = c.pink, bold = true },
  }
end

return M
