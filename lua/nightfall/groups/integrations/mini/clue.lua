--- mini.clue highlights.
local palette = require("nightfall.palette")
local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local accent = palette.accent(c, flavor)
  return {
    MiniClueBorder = { link = "FloatBorder" },
    MiniClueDescGroup = { fg = c.cyan },
    MiniClueDescSingle = { fg = c.fg },
    MiniClueNextKey = { fg = accent, bold = true },
    MiniClueNextKeyWithPostkeys = { fg = c.gold, bold = true },
    MiniClueSeparator = { fg = c.border },
    MiniClueTitle = { link = "FloatTitle" },
  }
end

return M
