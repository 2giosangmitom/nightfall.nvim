--- Snacks image highlights.
local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  return {
    SnacksImageAnchor = { fg = c.teal },
    SnacksImageSpinner = { fg = c.sky },
    SnacksImageLoading = { fg = c.gray },
    SnacksImageMath = { link = "@markup.math" },
  }
end

return M
