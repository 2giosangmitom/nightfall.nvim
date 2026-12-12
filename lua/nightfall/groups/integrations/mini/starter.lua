--- mini.starter highlights.
local palette = require("nightfall.palette")
local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local accent = palette.accent(c, flavor)
  return {
    MiniStarterCurrent = { bold = true, nocombine = true },
    MiniStarterFooter = { fg = c.gray, italic = true },
    MiniStarterHeader = { fg = accent, bold = true },
    MiniStarterInactive = { link = "Comment" },
    MiniStarterItem = { fg = c.fg },
    MiniStarterItemBullet = { fg = c.border },
    MiniStarterItemPrefix = { fg = c.gold },
    MiniStarterQuery = { fg = c.cyan, bold = true },
    MiniStarterSection = { fg = accent },
  }
end

return M
