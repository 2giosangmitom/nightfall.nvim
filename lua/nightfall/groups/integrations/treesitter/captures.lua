--- Tree-sitter captures documented by nvim-treesitter. See its CONTRIBUTING.md.
--- Generic parent groups are also defined as fallbacks for future subcaptures.

local utils = require("nightfall.utils")
local palette = require("nightfall.palette")

local M = {}

---@param c NightfallPalette
---@param styles NightfallStyles
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, styles, flavor)
  local vary_color = utils.vary_color(flavor)
  local on_accent = palette.on_accent(c, flavor)
  local string_special = vary_color(c.cream, { ["deeper-night"] = c.yellow, maron = c.peach, winter = c.sky })
  local markup_link = vary_color(c.blue, { ["deeper-night"] = c.cyan, maron = c.teal })
  local markup_raw =
    vary_color(c.cream, { nightfall = c.orange, ["deeper-night"] = c.yellow, maron = c.sand, winter = c.purple })
  local headings = {
    vary_color(c.purple, { nightfall = c.teal, ["deeper-night"] = c.green, maron = c.coral, winter = c.blue }),
    vary_color(c.pink, { ["deeper-night"] = c.rose, maron = c.sand, winter = c.purple }),
    vary_color(c.gold, { maron = c.yellow, winter = c.orange }),
    vary_color(c.teal, { ["deeper-night"] = c.lime }),
    vary_color(c.blue, { ["deeper-night"] = c.sky, maron = c.sky, winter = c.green }),
    vary_color(c.coral, { ["deeper-night"] = c.cream, maron = c.lavender, winter = c.rose }),
  }

  return {
    -- Variables
    ["@variable"] = { link = "Identifier" },
    ["@variable.builtin"] = {
      fg = vary_color(c.pink, { nightfall = c.orange, ["deeper-night"] = c.rose, maron = c.coral, winter = c.pink }),
      style = styles.variables,
    },
    ["@variable.parameter"] = {
      fg = vary_color(
        c.peach,
        { nightfall = c.lavender, ["deeper-night"] = c.silver, maron = c.sand, winter = c.lavender }
      ),
      style = styles.parameters,
    },
    ["@variable.parameter.builtin"] = {
      fg = vary_color(c.coral, { maron = c.gold, winter = c.pink }),
      style = styles.parameters,
    },
    ["@variable.member"] = {
      fg = vary_color(c.lavender, { ["deeper-night"] = c.sky, maron = c.sand, winter = c.lavender }),
      style = styles.properties,
    },

    -- Constants
    ["@constant"] = { link = "Constant" },
    ["@boolean"] = { link = "Boolean" },
    ["@number"] = { link = "Number" },
    ["@number.float"] = { link = "Float" },
    ["@constant.builtin"] = {
      fg = vary_color(
        c.lavender,
        { nightfall = c.orange, ["deeper-night"] = c.pink, maron = c.orange, winter = c.pink }
      ),
      style = styles.constants,
    },
    ["@constant.macro"] = { link = "Macro" },

    -- Modules and namespaces
    ["@module"] = {
      fg = vary_color(
        c.silver,
        { nightfall = c.white, ["deeper-night"] = c.cream, maron = c.sand, winter = c.lavender }
      ),
    },
    ["@module.builtin"] = { fg = vary_color(c.cyan, { ["deeper-night"] = c.teal, maron = c.orange }) },
    ["@label"] = { link = "Label" },

    -- Strings and characters
    ["@string"] = { link = "String" },
    ["@string.documentation"] = {
      fg = vary_color(c.gold, { ["deeper-night"] = c.orange, maron = c.peach, winter = c.teal }),
      style = styles.comments,
    },
    ["@string.regexp"] = {
      fg = vary_color(
        c.blue,
        { nightfall = c.cyan, ["deeper-night"] = c.lavender, maron = c.coral, winter = c.purple }
      ),
    },
    ["@string.escape"] = { fg = vary_color(c.cyan, { ["deeper-night"] = c.sky, maron = c.orange }) },
    ["@string.special"] = { fg = string_special },
    ["@string.special.path"] = { fg = string_special, underline = true },
    ["@string.special.symbol"] = {
      fg = vary_color(c.purple, { ["deeper-night"] = c.lavender, maron = c.coral, winter = c.magenta }),
    },
    ["@string.special.url"] = { fg = markup_link, underline = true },
    ["@character"] = { link = "Character" },
    ["@character.special"] = { link = "SpecialChar" },

    -- Types, attributes, and properties
    ["@type"] = { link = "Type" },
    ["@type.builtin"] = {
      fg = vary_color(c.sky, { nightfall = c.cyan, ["deeper-night"] = c.cyan, maron = c.teal, winter = c.gold }),
      style = styles.types,
    },
    ["@type.definition"] = { link = "Typedef" },
    ["@attribute"] = {
      fg = vary_color(
        c.magenta,
        { nightfall = c.cyan, ["deeper-night"] = c.lavender, maron = c.orange, winter = c.gold }
      ),
    },
    ["@attribute.builtin"] = {
      fg = vary_color(c.purple, { ["deeper-night"] = c.rose, maron = c.peach, winter = c.gold }),
    },
    ["@property"] = {
      fg = vary_color(
        c.sky,
        { nightfall = c.lavender, ["deeper-night"] = c.pink, maron = c.peach, winter = c.lavender }
      ),
      style = styles.properties,
    },
    ["@property.json"] = { link = "Label" },
    ["@property.jsonc"] = { link = "Label" },

    -- Functions
    ["@function"] = { link = "Function" },
    ["@function.builtin"] = {
      fg = vary_color(c.cyan, { nightfall = c.blue, ["deeper-night"] = c.cream, maron = c.lime, winter = c.blue }),
      style = styles.functions,
    },
    ["@function.call"] = { link = "Function" },
    ["@function.macro"] = { link = "Macro" },
    ["@function.method"] = { link = "Function" },
    ["@function.method.call"] = { link = "Function" },
    ["@constructor"] = {
      fg = vary_color(c.blue, { nightfall = c.cyan, ["deeper-night"] = c.sky, maron = c.coral, winter = c.green }),
    },

    -- Operators and keywords
    ["@operator"] = { link = "Operator" },
    ["@keyword"] = { link = "Keyword" },
    ["@keyword.coroutine"] = {
      fg = vary_color(c.cream, { ["deeper-night"] = c.pink, maron = c.teal, winter = c.red }),
      style = styles.coroutines,
    },
    ["@keyword.function"] = { link = "Keyword" },
    ["@keyword.operator"] = {
      fg = vary_color(c.silver, { nightfall = c.pink, ["deeper-night"] = c.yellow, maron = c.orange, winter = c.red }),
      style = styles.keywords,
    },
    ["@keyword.import"] = { link = "Include" },
    ["@keyword.type"] = {
      fg = vary_color(c.cyan, { ["deeper-night"] = c.lavender, winter = c.red }),
      style = styles.keywords,
    },
    ["@keyword.modifier"] = {
      fg = vary_color(c.sky, { ["deeper-night"] = c.purple, maron = c.pink, winter = c.red }),
      style = styles.keywords,
    },
    ["@keyword.repeat"] = { link = "Repeat" },
    ["@keyword.return"] = {
      fg = vary_color(c.coral, { nightfall = c.pink, maron = c.orange, winter = c.red }),
      style = styles.keywords,
    },
    ["@keyword.debug"] = { link = "Debug" },
    ["@keyword.exception"] = { link = "Exception" },
    ["@keyword.conditional"] = { link = "Conditional" },
    ["@keyword.conditional.ternary"] = { link = vary_color("Operator", { nightfall = "Conditional" }) },
    ["@keyword.directive"] = { link = "PreProc" },
    ["@keyword.directive.define"] = { link = "Define" },

    -- Punctuation
    ["@punctuation"] = { link = "Delimiter" },
    ["@punctuation.delimiter"] = { link = "Delimiter" },
    ["@punctuation.bracket"] = vary_color({ link = "Delimiter" }, { winter = { fg = c.sky } }),
    ["@punctuation.special"] = { link = "SpecialChar" },

    -- Comments
    ["@comment"] = { link = "Comment" },
    ["@comment.documentation"] = { link = "SpecialComment" },
    ["@comment.error"] = { fg = on_accent, bg = c.red, bold = true },
    ["@comment.warning"] = { fg = on_accent, bg = c.yellow, bold = true },
    ["@comment.todo"] = { link = "Todo" },
    ["@comment.note"] = { fg = on_accent, bg = c.cyan, bold = true },

    -- Markup
    ["@markup"] = { fg = c.fg },
    ["@markup.strong"] = {
      fg = vary_color(c.latte, { ["deeper-night"] = c.cream, maron = c.sand, winter = c.fg }),
      bold = true,
    },
    ["@markup.italic"] = { italic = true },
    ["@markup.strikethrough"] = { fg = c.gray, strikethrough = true },
    ["@markup.underline"] = { underline = true },
    ["@markup.heading"] = { fg = headings[1], bold = true },
    ["@markup.heading.1"] = { fg = headings[1], bold = true },
    ["@markup.heading.2"] = { fg = headings[2], bold = true },
    ["@markup.heading.3"] = { fg = headings[3], bold = true },
    ["@markup.heading.4"] = { fg = headings[4], bold = true },
    ["@markup.heading.5"] = { fg = headings[5], bold = true },
    ["@markup.heading.6"] = { fg = headings[6], bold = true },
    ["@markup.quote"] = {
      fg = utils.darken(vary_color(c.blue, { ["deeper-night"] = c.teal, maron = c.sand }), 0.85, c.gray),
      italic = true,
    },
    ["@markup.math"] = {
      fg = vary_color(c.purple, { ["deeper-night"] = c.lavender, maron = c.orange, winter = c.magenta }),
    },
    ["@markup.link"] = { fg = markup_link },
    ["@markup.link.label"] = {
      fg = vary_color(c.coral, { ["deeper-night"] = c.rose, maron = c.peach, winter = c.rose }),
    },
    ["@markup.link.url"] = { fg = markup_link, underline = true },
    ["@markup.raw"] = { fg = markup_raw },
    ["@markup.raw.block"] = { fg = markup_raw },
    ["@markup.list"] = { fg = vary_color(c.pink, { ["deeper-night"] = c.sky, maron = c.coral, winter = c.purple }) },
    ["@markup.list.checked"] = { fg = c.green },
    ["@markup.list.unchecked"] = { fg = c.subtle },

    -- Diffs
    ["@diff.plus"] = { link = "Added" },
    ["@diff.minus"] = { link = "Removed" },
    ["@diff.delta"] = { link = "Changed" },

    -- Markup languages such as HTML and Vue
    ["@tag"] = { link = "Tag" },
    ["@tag.builtin"] = { fg = vary_color(c.purple, { ["deeper-night"] = c.cream, maron = c.orange, winter = c.green }) },
    ["@tag.attribute"] = {
      fg = vary_color(
        c.cyan,
        { nightfall = c.lavender, ["deeper-night"] = c.sky, maron = c.sand, winter = c.lavender }
      ),
      italic = true,
    },
    ["@tag.delimiter"] = {
      fg = vary_color(c.blue, { nightfall = c.gray, ["deeper-night"] = c.teal, maron = c.cream, winter = c.silver }),
    },
  }
end

return M
