--- mini.diff highlights.
local U = require("nightfall.utils")
local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  return {
    MiniDiffSignAdd = { fg = c.green },
    MiniDiffSignChange = { fg = c.yellow },
    MiniDiffSignDelete = { fg = c.red },
    MiniDiffOverAdd = { bg = c.diff_add },
    MiniDiffOverChange = { bg = c.diff_change },
    MiniDiffOverChangeBuf = { bg = U.blend(c.yellow, c.bg, 0.3) },
    MiniDiffOverContext = { bg = c.bg_alt },
    MiniDiffOverContextBuf = { bg = c.surface },
    MiniDiffOverDelete = { bg = c.diff_delete },
  }
end

return M
