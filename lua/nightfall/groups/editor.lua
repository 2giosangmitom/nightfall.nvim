--- Neovim UI highlights through 0.13. See `:h highlight-groups`.

local utils = require("nightfall.utils")
local palette = require("nightfall.palette")

local M = {}

---@param c NightfallPalette
---@param o NightfallOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local vary_color = utils.vary_color(flavor)
  local accent = palette.accent(c, flavor)
  local on_accent = palette.on_accent(c, flavor)

  local float_bg = utils.background(c.bg_float, o.transparent)
  local bar_bg = utils.background(c.bg_statusline, o.transparent)
  local function wash(hex, amount) return utils.blend(hex, c.bg, amount) end
  local menu_bg = utils.background(c.bg_popup, o.transparent)
  local menu_match = vary_color(c.blue, { ["deeper-night"] = c.sky, maron = c.gold })
  local menu_detail = utils.blend(c.fg, c.gray, 0.25)
  local inactive_bg = utils.background(o.dim_inactive and c.bg_sidebar or c.bg, o.transparent)
  local inactive_fg = o.dim_inactive and utils.darken(c.fg, 0.75, c.bg) or c.fg
  local cursorline = c.bg_highlight
  local visual = c.bg_visual

  return {
    -- Text area
    ColorColumn = { bg = cursorline },
    Conceal = { fg = c.subtle },
    Cursor = { fg = c.bg, bg = c.fg },
    lCursor = { fg = c.bg, bg = c.fg },
    CursorIM = { link = "Cursor" },
    TermCursor = { fg = c.bg, bg = c.fg },
    CursorColumn = { bg = cursorline },
    CursorLine = { bg = cursorline },
    MCursor = { fg = on_accent, bg = accent },
    MCursorVisual = { bg = wash(accent, 0.22) },
    EndOfBuffer = { fg = c.border },
    Normal = { fg = c.fg, bg = utils.background(c.bg, o.transparent) },
    NormalNC = { fg = inactive_fg, bg = inactive_bg },
    NonText = { fg = c.subtle },
    SpecialKey = { fg = c.border },
    Whitespace = { fg = c.border },
    Directory = { fg = accent },
    Title = { fg = accent, bold = true },
    Visual = { bg = visual },
    VisualNOS = { bg = visual },
    MatchParen = {
      fg = vary_color(c.gold, { ["deeper-night"] = c.magenta, winter = c.lime }),
      bg = c.overlay,
      bold = true,
    },

    -- Gutter
    LineNr = { fg = c.subtle },
    LineNrAbove = { link = "LineNr" },
    LineNrBelow = { link = "LineNr" },
    CursorLineNr = { fg = vary_color(c.latte, { maron = c.yellow }), bold = true },
    SignColumn = { fg = c.border, bg = utils.background(c.bg, o.transparent) },
    CursorLineSign = { link = "SignColumn" },
    FoldColumn = { fg = c.border, bg = utils.background(c.bg, o.transparent) },
    CursorLineFold = { link = "FoldColumn" },
    Folded = { fg = accent, bg = c.bg_highlight },

    -- Search and substitution
    Search = {
      fg = on_accent,
      bg = c.bg_search,
    },
    CurSearch = {
      fg = on_accent,
      bg = vary_color(c.coral, { nightfall = c.pink, maron = c.gold }),
      bold = true,
    },
    IncSearch = { fg = on_accent, bg = c.peach, bold = true },
    Substitute = { fg = on_accent, bg = accent, bold = true },
    QuickFixLine = { bg = c.bg_selection, bold = true },

    -- Diffs
    DiffAdd = { bg = c.diff_add },
    DiffChange = { bg = c.diff_change },
    DiffDelete = { bg = c.diff_delete },
    DiffText = { bg = c.diff_text, bold = true },
    DiffTextAdd = { bg = utils.blend(c.green, c.bg, 0.3), bold = true },

    -- Messages
    ErrorMsg = { fg = c.error, bold = true },
    WarningMsg = { fg = c.warning, bold = true },
    OkMsg = { fg = c.green, bold = true },
    StdoutMsg = { fg = c.fg },
    StderrMsg = { fg = c.coral },
    ModeMsg = { fg = accent, bold = true },
    MoreMsg = { fg = c.latte },
    MsgArea = { fg = c.fg },
    MsgSeparator = { fg = c.border, bg = float_bg },
    Question = { fg = accent, bold = true },

    -- Floating windows
    NormalFloat = { fg = c.fg, bg = float_bg },
    FloatBorder = { fg = c.border_highlight, bg = float_bg },
    FloatTitle = { fg = accent, bg = float_bg, bold = true },
    FloatFooter = { fg = c.gray, bg = float_bg },
    FloatShadow = { bg = c.black, blend = 40 },
    FloatShadowThrough = { bg = c.black, blend = 80 },

    -- Completion popup
    Pmenu = { fg = c.fg, bg = menu_bg },
    PmenuSel = { fg = on_accent, bg = accent, bold = true, blend = 0 },
    PmenuKind = { fg = accent, bg = menu_bg },
    PmenuKindSel = { link = "PmenuSel" },
    PmenuExtra = { fg = menu_detail, bg = menu_bg },
    PmenuExtraSel = { link = "PmenuSel" },
    PmenuMatch = { fg = menu_match, bg = menu_bg, bold = true },
    PmenuMatchSel = { fg = on_accent, bg = accent, bold = true, underline = true, blend = 0 },
    PmenuSbar = { bg = c.bg_highlight },
    PmenuThumb = { bg = c.border },
    PmenuBorder = { fg = c.border, bg = menu_bg },
    PmenuShadow = { bg = c.black, blend = 40 },
    PmenuShadowThrough = { bg = c.black, blend = 80 },
    WildMenu = { link = "PmenuSel" },
    ComplMatchIns = { fg = c.cyan },
    ComplHint = { fg = c.subtle, italic = true },
    ComplHintMore = { fg = c.subtle },
    PreInsert = { fg = c.subtle },

    -- Snippets
    SnippetTabstop = { bg = wash(accent, 0.2) },
    SnippetTabstopActive = { bg = wash(accent, 0.35), bold = true },

    -- Spelling
    SpellBad = { sp = c.error, undercurl = true },
    SpellCap = { sp = c.warning, undercurl = true },
    SpellLocal = { sp = c.info, undercurl = true },
    SpellRare = { sp = c.hint, undercurl = true },

    -- Statusline, tabline and winbar
    StatusLine = { fg = c.silver, bg = bar_bg },
    StatusLineNC = { fg = c.subtle, bg = bar_bg },
    StatusLineRemote = { fg = accent, bg = utils.background(c.bg_statusline, o.transparent), bold = true },
    StatusLineTerm = { fg = c.green, bg = bar_bg },
    StatusLineTermNC = { fg = utils.darken(c.green, 0.6, c.bg), bg = bar_bg },
    TabLine = { fg = c.gray, bg = bar_bg },
    TabLineFill = { bg = bar_bg },
    TabLineSel = { fg = accent, bg = utils.background(c.bg, o.transparent), bold = true },
    WinBar = { fg = c.latte, bg = utils.background(c.bg, o.transparent), bold = true },
    WinBarNC = { fg = c.subtle, bg = inactive_bg },
    WinSeparator = { fg = c.border },
    VertSplit = { link = "WinSeparator" },

    -- Debugging
    debugPC = { bg = wash(c.sky, 0.2) },
    debugBreakpoint = { fg = c.red, bg = wash(c.red, 0.2) },

    -- Graphical interfaces
    Menu = { fg = c.fg, bg = menu_bg },
    Scrollbar = { bg = c.border },
    Tooltip = { fg = c.fg, bg = float_bg },
  }
end

return M
