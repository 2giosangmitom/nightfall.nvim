--- Shared completion and symbol kind colors.

local utils = require("nightfall.utils")
local M = {}

--- The color of every kind, keyed by kind name.
---@param c NightfallPalette
---@param flavor NightfallFlavor
---@return table<string,string>
function M.colors(c, flavor)
  local vary_color = utils.vary_color(flavor)
  local function_fg = vary_color(c.teal, { ["deeper-night"] = c.green, maron = c.lime, winter = c.blue })
  local property = vary_color(c.sky, { ["deeper-night"] = c.pink, maron = c.peach, winter = c.lavender })
  local type_fg = vary_color(c.blue, { ["deeper-night"] = c.cyan, maron = c.cyan, winter = c.gold })
  local number = vary_color(c.lavender, { ["deeper-night"] = c.teal, maron = c.teal, winter = c.pink })
  local constant = vary_color(c.purple, { ["deeper-night"] = c.cream, maron = c.coral, winter = c.fg })

  return {
    Text = vary_color(c.yellow, { maron = c.sand, winter = c.purple }),
    Method = function_fg,
    Function = function_fg,
    Constructor = vary_color(c.blue, { ["deeper-night"] = c.sky, maron = c.coral, winter = c.green }),
    Field = vary_color(c.lavender, { ["deeper-night"] = c.sky, maron = c.sand, winter = c.lavender }),
    Variable = vary_color(c.latte, { ["deeper-night"] = c.yellow, maron = c.peach, winter = c.fg }),
    Class = type_fg,
    Interface = type_fg,
    Module = vary_color(c.silver, { ["deeper-night"] = c.cream, maron = c.sand, winter = c.lavender }),
    Property = property,
    Unit = number,
    Value = number,
    Enum = type_fg,
    Keyword = vary_color(c.pink, { ["deeper-night"] = c.coral, maron = c.orange, winter = c.red }),
    Snippet = vary_color(c.magenta, { ["deeper-night"] = c.purple, maron = c.coral, winter = c.magenta }),
    Color = c.cyan,
    File = c.sky,
    Reference = c.lime,
    Folder = c.gold,
    EnumMember = vary_color(constant, { winter = c.pink }),
    Constant = constant,
    Struct = type_fg,
    Event = c.orange,
    Operator = vary_color(c.silver, { ["deeper-night"] = c.yellow, maron = c.yellow, winter = c.orange }),
    TypeParameter = vary_color(c.sky, { ["deeper-night"] = c.cyan, maron = c.cyan, winter = c.gold }),
  }
end

--- One highlight group per kind, named `<prefix><Kind>`.
---@param c NightfallPalette
---@param flavor NightfallFlavor
---@param prefix string Group name prefix, such as `"BlinkCmpKind"`.
---@return table<string,table>
function M.groups(c, flavor, prefix)
  local result = {}

  for name, color in pairs(M.colors(c, flavor)) do
    result[prefix .. name] = { fg = color }
  end

  return result
end

--- LSP SymbolKind names, used by outline and breadcrumb integrations.
---@param c NightfallPalette
---@param flavor NightfallFlavor
---@return table<string,string>
function M.symbol_colors(c, flavor)
  local colors = M.colors(c, flavor)
  colors.Number = colors.Value
  for _, name in ipairs({ "Text", "Unit", "Value", "Keyword", "Snippet", "Color", "Reference", "Folder" }) do
    colors[name] = nil
  end
  colors.Array = colors.Class
  colors.Boolean = utils.vary_color(flavor)(colors.Constant, { winter = c.pink })
  colors.Key = colors.Property
  colors.Namespace = colors.Module
  colors.Null = colors.Constant
  colors.Object = colors.Class
  colors.Package = colors.Module
  colors.String = utils.vary_color(flavor)(c.yellow, { maron = c.sand, winter = c.purple })
  return colors
end

return M
