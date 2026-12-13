--- https://github.com/MeanderingProgrammer/render-markdown.nvim

local utils = require("nightfall.utils")
local palette = require("nightfall.palette")

local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local vary_color = utils.vary_color(flavor)
  local accent = palette.accent(c, flavor)
  local code_bg = utils.background(c.bg_alt, o.transparent)
  local link = vary_color(c.cyan, { winter = c.blue })

  --- Colors for the six rendered heading levels.
  local headings = { vary_color(c.green, { winter = c.teal }), c.pink, c.gold, c.lime, c.blue, c.cream }

  local result = {
    RenderMarkdownCode = { bg = code_bg },
    RenderMarkdownCodeFallback = { fg = c.fg },
    RenderMarkdownCodeInfo = { fg = c.gray },
    RenderMarkdownPadding = { bg = utils.background(c.bg, o.transparent) },
    RenderMarkdownCodeInline = { fg = vary_color(c.cream, { winter = c.purple }), bg = c.surface },
    RenderMarkdownCodeBorder = { fg = c.border, bg = code_bg },
    RenderMarkdownBullet = { fg = accent },
    RenderMarkdownDash = { fg = vary_color(c.border, { winter = c.subtle }) },
    RenderMarkdownQuote = { fg = c.gray },
    RenderMarkdownIndent = { fg = c.border },
    RenderMarkdownSign = { fg = c.border },
    RenderMarkdownMath = {
      fg = vary_color(c.teal, { nightfall = c.lavender, winter = c.orange }),
      italic = true,
    },
    RenderMarkdownLink = { fg = link, underline = true },
    RenderMarkdownLinkTitle = { fg = link },
    RenderMarkdownWikiLink = { fg = link, underline = true },
    RenderMarkdownHtmlComment = { link = "Comment" },
    RenderMarkdownInlineHighlight = { fg = palette.on_accent(c, flavor), bg = c.gold },

    RenderMarkdownTableHead = { fg = accent, bold = true },
    RenderMarkdownTableRow = { fg = c.gray },
    RenderMarkdownTableFill = { fg = c.border },

    RenderMarkdownUnchecked = { fg = c.subtle },
    RenderMarkdownChecked = { fg = c.green },
    RenderMarkdownTodo = { fg = c.gold, bold = true },

    RenderMarkdownSuccess = { fg = c.green },
    RenderMarkdownInfo = { fg = c.sky },
    RenderMarkdownHint = { fg = c.cyan },
    RenderMarkdownWarn = { fg = c.yellow },
    RenderMarkdownError = { fg = c.red },
  }

  for level, fg in ipairs(headings) do
    result["RenderMarkdownQuote" .. level] = { fg = fg }
    result["RenderMarkdownH" .. level] = { fg = fg, bold = true }
    result["RenderMarkdownH" .. level .. "Bg"] =
      { fg = fg, bg = utils.blend(fg, c.bg, vary_color(0.14, { winter = 0.1 })), bold = true }
  end

  return result
end

return M
