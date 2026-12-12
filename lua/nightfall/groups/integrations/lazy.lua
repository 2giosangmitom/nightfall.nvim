--- https://github.com/folke/lazy.nvim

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

  return {
    LazyNormal = { link = "NormalFloat" },
    LazyButton = { fg = c.silver, bg = c.surface },
    LazyButtonActive = {
      fg = vary_color(c.silver, { winter = c.fg }),
      bg = vary_color(utils.lighten(c.surface, 0.875), { winter = c.overlay }),
      bold = true,
    },
    LazyH1 = { fg = palette.on_accent(c, flavor), bg = vary_color(accent, { maron = c.yellow }), bold = true },
    LazyH2 = { fg = accent, bold = true },
    LazyComment = { link = "Comment" },
    LazyProp = { fg = c.gray },
    LazyValue = { fg = c.cyan },
    LazyDir = { fg = c.sky },
    LazyUrl = { fg = c.sky, underline = true },
    LazyDimmed = { fg = c.subtle },
    LazyNoCond = { fg = c.red },
    LazyLocal = { fg = c.gold },
    LazySpecial = { fg = c.lavender },
    LazyProgressDone = { fg = c.green, bold = true },
    LazyProgressTodo = { fg = c.border, bold = true },
    LazyCommit = { fg = c.silver },
    LazyCommitIssue = { fg = c.pink },
    LazyCommitScope = { fg = c.teal, italic = true },
    LazyCommitType = { fg = c.yellow, bold = true },
    LazyTaskOutput = { fg = c.fg },
    LazyReasonCmd = { fg = c.cream },
    LazyReasonEvent = { fg = c.yellow },
    LazyReasonFt = { fg = c.green },
    LazyReasonImport = { fg = c.blue },
    LazyReasonKeys = { fg = c.teal },
    LazyReasonPlugin = { fg = c.purple },
    LazyReasonRequire = { fg = c.peach },
    LazyReasonRuntime = { fg = c.orange },
    LazyReasonSource = { fg = c.cyan },
    LazyReasonStart = { fg = c.pink },
  }
end

return M
