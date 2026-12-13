--- https://github.com/rcarriga/nvim-notify

local U = require("nightfall.utils")

local M = {}

--- Palette color per notification level.
---@private
local LEVELS = {
  ERROR = "error",
  WARN = "warning",
  INFO = "info",
  DEBUG = "gray",
  TRACE = "lavender",
}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local result = {}
  local border_alpha = U.vary_color(flavor)(0.6, { winter = 0.9 })

  for level, name in pairs(LEVELS) do
    local fg = c[name]

    result["Notify" .. level .. "Border"] = { fg = U.blend(fg, c.bg, border_alpha) }
    result["Notify" .. level .. "Icon"] = { fg = fg }
    result["Notify" .. level .. "Title"] = { fg = fg, bold = true }
    result["Notify" .. level .. "Body"] = { fg = c.fg, bg = U.background(c.bg_float, o.transparent) }
  end

  return result
end

return M
