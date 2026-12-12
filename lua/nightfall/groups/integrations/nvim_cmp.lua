--- https://github.com/hrsh7th/nvim-cmp

local kinds = require("nightfall.groups.kinds")

local palette = require("nightfall.palette")
local utils = require("nightfall.utils")

local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local accent = palette.accent(c, flavor)
  local menu_bg = utils.background(c.bg_popup, o.transparent)
  local match = utils.vary_color(flavor)(c.blue, { ["deeper-night"] = c.sky, maron = c.gold })
  local detail = utils.blend(c.fg, c.gray, 0.25)

  local result = vim.tbl_extend("error", {
    CmpPmenu = { link = "Pmenu" },
    CmpBorder = { link = "PmenuBorder" },
    CmpDoc = { fg = c.fg, bg = menu_bg },
    CmpDocBorder = { fg = c.border, bg = menu_bg },
    CmpSel = { link = "PmenuSel" },
    CmpItemAbbr = { fg = c.latte },
    CmpItemAbbrDeprecated = { fg = c.red, strikethrough = true },
    CmpItemAbbrMatch = { fg = match, bold = true },
    CmpItemAbbrMatchFuzzy = { fg = match },
    CmpItemMenu = { fg = detail, italic = true },
    CmpItemKind = { fg = accent },
    CmpItemKindIcon = { link = "CmpItemKind" },
    CmpGhostText = { fg = c.gray, italic = true },
  }, kinds.groups(c, flavor, "CmpItemKind"))

  for name in pairs(kinds.colors(c, flavor)) do
    local group = "CmpItemKind" .. name
    result[group .. "Icon"] = { link = group }
  end
  return result
end

return M
