--- https://github.com/nvim-mini/mini.nvim
local M = {}

---@class NightfallMiniOptions: NightfallIntegrationOptions, NightfallMiniConfig

---@param c NightfallPalette
---@param o NightfallMiniOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local result = require("nightfall.groups.integrations.mini.base").get(c, o, flavor)

  if o.icons then
    result = vim.tbl_extend("error", result, require("nightfall.groups.integrations.mini.icons").get(c))
  end
  if o.trailspace then
    result = vim.tbl_extend("error", result, require("nightfall.groups.integrations.mini.trailspace").get(c))
  end
  if o.indentscope then
    result = vim.tbl_extend("error", result, require("nightfall.groups.integrations.mini.indentscope").get(c, flavor))
  end
  return result
end

return M
