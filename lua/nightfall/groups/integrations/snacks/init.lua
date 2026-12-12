--- https://github.com/folke/snacks.nvim
local M = {}

---@class NightfallSnacksOptions: NightfallIntegrationOptions, NightfallSnacksConfig

---@param c NightfallPalette
---@param o NightfallSnacksOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local result = {}
  for module in pairs(require("nightfall.config").defaults.integrations.snacks) do
    local settings = o[module]
    if type(settings) == "table" and settings.enabled then
      local highlights = require("nightfall.groups.integrations.snacks." .. module)
      result = vim.tbl_extend(
        "error",
        result,
        highlights.get(
          c,
          vim.tbl_extend("force", settings, {
            transparent = o.transparent,
            styles = o.styles,
          }),
          flavor
        )
      )
    end
  end
  return result
end

return M
