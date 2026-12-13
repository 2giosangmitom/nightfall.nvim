--- https://github.com/nvim-tree/nvim-tree.lua

local U = require("nightfall.utils")
local palette = require("nightfall.palette")

local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local accent = palette.accent(c, flavor)
  local vary_color = U.vary_color(flavor)
  local panel_bg = U.background(c.bg_sidebar, o.transparent)

  local result = {
    NvimTreeNormal = { fg = c.fg, bg = panel_bg },
    NvimTreeNormalNC = { fg = c.fg, bg = panel_bg },
    NvimTreeNormalFloat = { link = "NormalFloat" },
    NvimTreeWinSeparator = { fg = vary_color(c.border, { winter = c.border_muted }), bg = panel_bg },
    NvimTreeEndOfBuffer = { fg = c.bg_sidebar },
    NvimTreeCursorLine = { bg = c.bg_selection },
    NvimTreeStatusLine = { link = "StatusLine" },
    NvimTreeStatusLineNC = { link = "StatusLineNC" },

    NvimTreeRootFolder = { fg = accent, bold = true },
    NvimTreeFolderName = { fg = vary_color(c.fg, { winter = accent }) },
    NvimTreeOpenedFolderName = { fg = vary_color(c.latte, { winter = accent }), bold = true },
    NvimTreeEmptyFolderName = { fg = c.gray },
    NvimTreeFolderIcon = { fg = accent },
    NvimTreeOpenedFolderIcon = { fg = accent },
    NvimTreeClosedFolderIcon = { fg = accent },
    NvimTreeFolderArrowClosed = { fg = c.gray },
    NvimTreeFolderArrowOpen = { fg = accent },
    NvimTreeFileIcon = { fg = c.silver },
    NvimTreeSymlink = { fg = c.cyan, italic = true },
    NvimTreeSymlinkFolderName = { fg = c.cyan, italic = true },
    NvimTreeSpecialFile = { fg = c.gold, underline = true },
    NvimTreeExecFile = { fg = c.green, bold = true },
    NvimTreeImageFile = { fg = c.magenta },
    NvimTreeOpenedHL = { fg = accent, bold = true },
    NvimTreeModifiedIcon = { fg = c.gold },
    NvimTreeIndentMarker = { fg = c.border_muted },
    NvimTreeBookmarkIcon = { fg = c.gold },
    NvimTreeBookmarkHL = { fg = c.gold },
    NvimTreeModifiedFileHL = { link = "NvimTreeModifiedIcon" },
    NvimTreeModifiedFolderHL = { link = "NvimTreeModifiedIcon" },
    NvimTreeHiddenIcon = { fg = c.gray },
    NvimTreeHiddenFileHL = { link = "NvimTreeHiddenIcon" },
    NvimTreeHiddenFolderHL = { link = "NvimTreeHiddenIcon" },
    NvimTreeHiddenDisplay = { link = "NvimTreeHiddenIcon" },
    NvimTreeWindowPicker = { fg = palette.on_accent(c, flavor), bg = accent, bold = true },
    NvimTreeLiveFilterPrefix = { fg = accent, bold = true },
    NvimTreeLiveFilterValue = { fg = c.fg, bold = true },

    NvimTreeGitNewIcon = { fg = c.green },
    NvimTreeGitDirtyIcon = { fg = c.yellow },
    NvimTreeGitStagedIcon = { fg = c.teal },
    NvimTreeGitMergeIcon = { fg = c.orange, bold = true },
    NvimTreeGitRenamedIcon = { fg = c.sky },
    NvimTreeGitDeletedIcon = { fg = c.red },
    NvimTreeGitIgnoredIcon = { fg = c.subtle },

    NvimTreeDiagnosticErrorIcon = { link = "DiagnosticError" },
    NvimTreeDiagnosticWarnIcon = { link = "DiagnosticWarn" },
    NvimTreeDiagnosticInfoIcon = { link = "DiagnosticInfo" },
    NvimTreeDiagnosticHintIcon = { link = "DiagnosticHint" },
  }

  for _, status in ipairs({ "Deleted", "Dirty", "Ignored", "Merge", "New", "Renamed", "Staged" }) do
    result["NvimTreeGitFile" .. status .. "HL"] = { link = "NvimTreeGit" .. status .. "Icon" }
    result["NvimTreeGitFolder" .. status .. "HL"] = { link = "NvimTreeGit" .. status .. "Icon" }
  end
  for _, severity in ipairs({ "Error", "Warn", "Info", "Hint" }) do
    result["NvimTreeDiagnostic" .. severity .. "FileHL"] = { link = "DiagnosticUnderline" .. severity }
    result["NvimTreeDiagnostic" .. severity .. "FolderHL"] = { link = "DiagnosticUnderline" .. severity }
  end
  return result
end

return M
