--- Highlights for the language-agnostic syntax groups. See `:h group-name`.

local utils = require("nightfall.utils")
local palette = require("nightfall.palette")

local M = {}

---@param c NightfallPalette
---@param o NightfallOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local vary_color = utils.vary_color(flavor)
  local styles = o.styles or {}
  local type_fg = vary_color(c.blue, { ["deeper-night"] = c.cyan, maron = c.cyan, winter = c.gold })

  return {
    Comment = { fg = c.gray, style = styles.comments },
    SpecialComment = { fg = utils.lighten(c.gray, 0.7, c.silver), style = styles.comments },

    Constant = {
      fg = vary_color(c.purple, { nightfall = c.orange, ["deeper-night"] = c.cream, maron = c.coral, winter = c.fg }),
      style = styles.constants,
    },
    String = {
      fg = vary_color(c.yellow, { maron = c.sand, winter = c.purple }),
      style = styles.strings,
    },
    Character = {
      fg = vary_color(
        c.peach,
        { nightfall = c.lavender, ["deeper-night"] = c.purple, maron = c.cyan, winter = c.purple }
      ),
      style = styles.characters,
    },
    Number = {
      fg = vary_color(c.lavender, { ["deeper-night"] = c.teal, maron = c.teal, winter = c.pink }),
      style = styles.numbers,
    },
    Float = { link = "Number" },
    Boolean = {
      fg = vary_color(c.coral, { nightfall = c.orange, ["deeper-night"] = c.pink, maron = c.sky, winter = c.pink }),
      style = styles.booleans,
    },

    Identifier = {
      fg = vary_color(c.latte, { nightfall = c.fg, ["deeper-night"] = c.yellow, maron = c.peach, winter = c.fg }),
      style = styles.variables,
    },
    Function = {
      fg = vary_color(c.teal, { nightfall = c.green, ["deeper-night"] = c.green, maron = c.lime, winter = c.blue }),
      style = styles.functions,
    },

    Statement = {
      fg = vary_color(c.pink, { nightfall = c.lavender, ["deeper-night"] = c.purple, maron = c.green, winter = c.red }),
    },
    Conditional = {
      fg = vary_color(c.purple, { nightfall = c.pink, maron = c.pink, winter = c.red }),
      style = styles.conditionals,
    },
    Repeat = {
      fg = vary_color(c.green, { ["deeper-night"] = c.cyan, maron = c.cyan, winter = c.red }),
      style = styles.loops,
    },
    Label = {
      fg = utils.blend(
        vary_color(c.cyan, { ["deeper-night"] = c.lavender, maron = c.gold, winter = c.lavender }),
        c.fg,
        0.85
      ),
      style = styles.properties,
    },
    Operator = {
      fg = vary_color(c.silver, { nightfall = c.fg, ["deeper-night"] = c.yellow, maron = c.yellow, winter = c.orange }),
      style = styles.operators,
    },
    Keyword = {
      fg = vary_color(c.pink, { ["deeper-night"] = c.coral, maron = c.orange, winter = c.red }),
      style = styles.keywords,
    },
    Exception = {
      fg = vary_color(c.red, { nightfall = c.lavender, ["deeper-night"] = c.blue, maron = c.blue }),
      style = styles.exceptions,
    },

    PreProc = {
      fg = vary_color(c.sky, { nightfall = c.cyan, ["deeper-night"] = c.pink, maron = c.pink, winter = c.red }),
    },
    Include = { fg = vary_color(c.pink, { ["deeper-night"] = c.lavender, maron = c.teal, winter = c.red }) },
    Define = { link = vary_color("PreProc", { nightfall = "Keyword" }) },
    Macro = vary_color({ link = "PreProc" }, { nightfall = { fg = c.lavender, style = styles.functions } }),
    PreCondit = { link = "PreProc" },

    Type = { fg = type_fg, style = styles.types },
    StorageClass = {
      fg = vary_color(c.lavender, { nightfall = c.cyan, ["deeper-night"] = c.cyan, maron = c.cyan, winter = c.red }),
    },
    Structure = { fg = vary_color(type_fg, { nightfall = c.pink }) },
    Typedef = vary_color({ link = "Type" }, { nightfall = { fg = c.cyan, style = styles.types } }),

    Special = { fg = vary_color(c.cyan, { ["deeper-night"] = c.sky, maron = c.lavender }) },
    SpecialChar = { fg = vary_color(c.coral, { nightfall = c.cyan, winter = c.orange }) },
    Tag = {
      fg = vary_color(c.magenta, { nightfall = c.cyan, ["deeper-night"] = c.rose, maron = c.coral, winter = c.green }),
    },
    Delimiter = {
      fg = vary_color(
        c.silver,
        { nightfall = c.gray, ["deeper-night"] = c.lavender, maron = c.cream, winter = c.gray }
      ),
    },
    Debug = { fg = vary_color(c.purple, { winter = c.magenta }) },

    Underlined = { fg = palette.accent(c, flavor), underline = true },
    Ignore = { fg = c.subtle },
    Error = { fg = c.red },
    Todo = { fg = palette.on_accent(c, flavor), bg = c.cyan, bold = true },

    -- Diff summary groups, used by `:h diff` and by plugins showing hunks.
    Added = { fg = c.green },
    Changed = { fg = c.yellow },
    Removed = { fg = c.red },
  }
end

return M
