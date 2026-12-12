--- https://github.com/stevearc/aerial.nvim

local kinds = require("nightfall.groups.kinds")

local U = require("nightfall.utils")
local palette = require("nightfall.palette")

local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local accent = palette.accent(c, flavor)

  local result = {
    AerialNormal = { fg = c.fg, bg = U.background(c.bg_sidebar, o.transparent) },
    AerialLine = { bg = c.bg_selection, bold = true },
    AerialLineNC = { bg = c.bg_alt },
    AerialGuide = { fg = c.border_muted },
    AerialGuide1 = { fg = c.border_muted },
    AerialGuide2 = { fg = c.subtle },
    AerialGuide3 = { fg = accent },
    AerialPrivate = { fg = c.gray },
    AerialProtected = { fg = c.gray },
  }
  for name, color in pairs(kinds.symbol_colors(c, flavor)) do
    result["Aerial" .. name] = { fg = color }
    result["Aerial" .. name .. "Icon"] = { link = "Aerial" .. name }
  end
  return result
end

return M
