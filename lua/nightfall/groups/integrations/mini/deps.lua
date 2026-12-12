--- mini.deps highlights.
local palette = require("nightfall.palette")
local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local accent = palette.accent(c, flavor)
  local on_accent = palette.on_accent(c, flavor)
  return {
    MiniDepsChangeAdded = { fg = c.green },
    MiniDepsChangeRemoved = { fg = c.red },
    MiniDepsHint = { fg = c.cyan },
    MiniDepsInfo = { fg = c.sky },
    MiniDepsMsgBreaking = { fg = c.orange, bold = true },
    MiniDepsPlaceholder = { fg = c.subtle },
    MiniDepsTitle = { fg = accent, bold = true },
    MiniDepsTitleError = { fg = on_accent, bg = c.red, bold = true },
    MiniDepsTitleSame = { fg = on_accent, bg = c.teal, bold = true },
    MiniDepsTitleUpdate = { fg = on_accent, bg = c.green, bold = true },
  }
end

return M
