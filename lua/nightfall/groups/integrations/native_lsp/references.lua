--- Reference highlighting and inline server annotations.
local U = require("nightfall.utils")
local palette = require("nightfall.palette")
local M = {}

---@param c NightfallPalette
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, flavor)
  local accent = palette.accent(c, flavor)
  local vary_color = U.vary_color(flavor)
  return {
    LspReferenceText = { bg = c.overlay },
    LspReferenceRead = { bg = c.overlay },
    LspReferenceWrite = { bg = vary_color(c.overlay, { winter = c.diff_change }) },
    LspReferenceTarget = { bg = c.overlay },
    LspInlayHint = { fg = c.gray, bg = U.blend(c.gray, c.bg, 0.06), italic = true },
    LspCodeLens = { fg = c.gray, italic = true },
    LspCodeLensSeparator = { fg = c.border },
    LspSignatureActiveParameter = {
      fg = accent,
      bg = U.blend(accent, c.bg, vary_color(0.16, { winter = 0.1 })),
      bold = true,
    },
  }
end

return M
