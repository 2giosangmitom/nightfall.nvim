--- Dashboard highlights.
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
    SnacksDashboardNormal = { fg = c.fg, bg = utils.background(c.bg, o.transparent) },
    SnacksDashboardHeader = {
      fg = vary_color(accent, { ["deeper-night"] = c.blue, maron = c.peach }),
      bold = true,
    },
    SnacksDashboardTitle = { fg = c.teal, bold = true },
    SnacksDashboardIcon = { fg = c.pink },
    SnacksDashboardKey = { fg = vary_color(c.blue, { ["deeper-night"] = c.pink, maron = c.cyan }) },
    SnacksDashboardDesc = { fg = c.fg },
    SnacksDashboardFile = { fg = c.sky },
    SnacksDashboardDir = { fg = c.gray },
    SnacksDashboardFooter = { fg = c.gray, italic = true },
    SnacksDashboardSpecial = { fg = c.lavender },
    SnacksDashboardTerminal = { fg = c.fg },
  }
end

return M
