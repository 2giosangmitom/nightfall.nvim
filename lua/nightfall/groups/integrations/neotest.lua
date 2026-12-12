--- https://github.com/nvim-neotest/neotest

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
    NeotestPassed = { fg = c.green },
    NeotestFailed = { fg = c.red },
    NeotestRunning = { fg = c.gold },
    NeotestSkipped = { fg = c.sky },
    NeotestUnknown = { fg = c.subtle },
    NeotestWatching = { fg = c.orange },
    NeotestTest = { fg = c.fg },
    NeotestNamespace = { fg = vary_color(c.cream, { winter = c.teal }) },
    NeotestFile = { fg = c.cyan },
    NeotestDir = { link = "Directory" },
    NeotestFocused = { fg = accent, bold = true, underline = true },
    NeotestAdapterName = { fg = c.magenta, bold = true },
    NeotestIndent = { fg = c.border_muted },
    NeotestExpandMarker = { fg = c.border },
    NeotestMarked = { fg = c.gold, bold = true },
    NeotestTarget = { fg = accent },
    NeotestWinSelect = { fg = accent, bold = true },
    NeotestBorder = { link = "FloatBorder" },
  }
end

return M
