--- https://github.com/nvim-neo-tree/neo-tree.nvim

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
  local panel_bg = utils.background(c.bg_sidebar, o.transparent)
  local editor_bg = utils.background(c.bg, o.transparent)

  return {
    NeoTreeNormal = { fg = c.fg, bg = panel_bg },
    NeoTreeNormalNC = { fg = c.fg, bg = panel_bg },
    NeoTreeWinSeparator = { fg = vary_color(c.border, { winter = c.border_muted }), bg = panel_bg },
    NeoTreeEndOfBuffer = { fg = c.bg_sidebar },
    NeoTreeFloatTitle = { link = "FloatTitle" },
    NeoTreeFloatBorder = { link = "FloatBorder" },
    NeoTreeTitleBar = { fg = palette.on_accent(c, flavor), bg = vary_color(accent, { maron = c.peach }), bold = true },

    NeoTreeRootName = { fg = accent, bold = true },
    NeoTreeDirectoryName = { fg = vary_color(c.fg, { winter = accent }) },
    NeoTreeDirectoryIcon = { fg = accent },
    NeoTreeFileName = { fg = c.fg },
    NeoTreeFileIcon = { fg = c.silver },
    NeoTreeFileNameOpened = { fg = accent, bold = true },
    NeoTreeSymbolicLinkTarget = { fg = c.cyan, italic = true },
    NeoTreeIndentMarker = { fg = c.border_muted },
    NeoTreeExpander = { fg = c.subtle },
    NeoTreeDimText = { fg = c.subtle },
    NeoTreeDotfile = { fg = c.gray },
    NeoTreeHiddenByName = { fg = c.gray },
    NeoTreeMessage = { fg = c.gray, italic = true },
    NeoTreeCursorLine = { bg = c.bg_selection },
    NeoTreeBufferNumber = { fg = c.subtle },
    NeoTreeModified = { fg = c.gold },

    NeoTreeGitAdded = { fg = c.green },
    NeoTreeGitConflict = { fg = c.orange, bold = true },
    NeoTreeGitDeleted = { fg = c.red },
    NeoTreeGitIgnored = { fg = c.subtle },
    NeoTreeGitModified = { fg = c.yellow },
    NeoTreeGitRenamed = { fg = c.sky },
    NeoTreeGitStaged = { fg = c.teal },
    NeoTreeGitUnstaged = { fg = c.coral },
    NeoTreeGitUntracked = { fg = c.lavender },

    NeoTreeFilterTerm = { fg = accent, bold = true },
    NeoTreeTabActive = { fg = accent, bg = panel_bg, bold = true },
    NeoTreeTabInactive = { fg = c.gray, bg = editor_bg },
    NeoTreeTabSeparatorActive = { fg = accent, bg = panel_bg },
    NeoTreeTabSeparatorInactive = { fg = c.bg, bg = editor_bg },
  }
end

return M
