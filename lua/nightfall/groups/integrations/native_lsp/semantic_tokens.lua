--- Semantic token highlights. See `:h lsp-semantic-highlight`.
local utils = require("nightfall.utils")
local M = {}

---@param c NightfallPalette
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, flavor)
  local vary_color = utils.vary_color(flavor)
  return {
    -- Leave plain variables to treesitter's more specific captures.
    ["@lsp.type.variable"] = {},
    ["@lsp.type.decorator"] = { fg = vary_color(c.magenta, { nightfall = c.cyan }) },
    ["@lsp.type.enumMember"] = {
      fg = vary_color(c.purple, { nightfall = c.orange, ["deeper-night"] = c.cream, maron = c.coral, winter = c.pink }),
    },
    ["@lsp.type.modifier"] = { fg = vary_color(c.cyan, { winter = c.red }) },
    ["@lsp.type.typeParameter"] = {
      fg = vary_color(c.sky, { ["deeper-night"] = c.cyan, maron = c.cyan, winter = c.gold }),
    },
    ["@lsp.typemod.function.defaultLibrary"] = {
      fg = vary_color(c.cyan, { nightfall = c.blue, ["deeper-night"] = c.cream, maron = c.cream, winter = c.blue }),
    },
    ["@lsp.typemod.variable.defaultLibrary"] = {
      fg = vary_color(c.peach, { nightfall = c.orange, winter = c.pink }),
    },
    ["@lsp.mod.deprecated"] = { sp = c.gray, strikethrough = true },
  }
end

return M
