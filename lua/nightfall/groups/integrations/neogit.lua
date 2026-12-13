--- https://github.com/NeogitOrg/neogit

local U = require("nightfall.utils")
local palette = require("nightfall.palette")

local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local accent = palette.accent(c, flavor)
  local on_accent = palette.on_accent(c, flavor)
  local selection = c.bg_selection
  local vary_color = U.vary_color(flavor)

  return {
    NeogitBranch = { fg = c.magenta, bold = true },
    NeogitRemote = { fg = c.green, bold = true },
    NeogitObjectId = { fg = c.gray },
    NeogitStash = { fg = c.gold },
    NeogitFold = { fg = c.border },
    NeogitFilePath = { fg = c.sky, italic = true },
    NeogitSectionHeader = { fg = accent, bold = true },
    NeogitCommitViewHeader = { fg = on_accent, bg = c.teal, bold = true },
    NeogitCursorLine = { bg = selection },

    NeogitHunkHeader = { fg = c.silver, bg = c.surface },
    NeogitHunkHeaderHighlight = { fg = on_accent, bg = accent, bold = true },
    NeogitHunkHeaderCursor = { link = "NeogitHunkHeaderHighlight" },
    NeogitHunkMergeHeader = { fg = c.teal, bg = c.surface, bold = true },
    NeogitHunkMergeHeaderHighlight = { fg = on_accent, bg = c.teal, bold = true },
    NeogitHunkMergeHeaderCursor = { link = "NeogitHunkMergeHeaderHighlight" },
    NeogitDiffHeader = { fg = accent, bg = c.surface, bold = true },
    NeogitDiffHeaderHighlight = { fg = on_accent, bg = accent, bold = true },
    NeogitFloatHeader = { fg = c.fg, bg = U.background(c.bg_float, o.transparent), bold = true },
    NeogitFloatHeaderHighlight = { fg = on_accent, bg = accent, bold = true },
    NeogitDiffContext = { bg = U.background(c.bg, o.transparent) },
    NeogitDiffContextHighlight = { bg = selection },
    NeogitDiffAdd = { fg = c.green, bg = c.diff_add },
    NeogitDiffAddHighlight = { fg = c.green, bg = U.blend(c.green, c.bg, vary_color(0.2, { winter = 0.16 })) },
    NeogitDiffDelete = { fg = c.red, bg = c.diff_delete },
    NeogitDiffDeleteHighlight = { fg = c.red, bg = U.blend(c.red, c.diff_delete, vary_color(0.08, { winter = 0.02 })) },
    NeogitDiffAddInline = { fg = c.fg, bg = U.blend(c.green, c.bg, 0.32), bold = true },
    NeogitDiffDeleteInline = { fg = c.fg, bg = U.blend(c.red, c.bg, 0.32), bold = true },
    NeogitDiffAddCursor = { fg = c.green, bg = selection },
    NeogitDiffDeleteCursor = { fg = c.red, bg = selection },
    NeogitDiffContextCursor = { bg = selection },
    NeogitDiffAdditions = { fg = c.green },

    NeogitChangeAdded = { fg = c.green, bold = true },
    NeogitChangeModified = { fg = c.yellow, bold = true },
    NeogitChangeDeleted = { fg = c.red, bold = true },
    NeogitChangeRenamed = { fg = c.sky, bold = true },
    NeogitChangeUpdated = { fg = c.orange, bold = true },
    NeogitChangeCopied = { fg = c.lavender, bold = true },
    NeogitChangeUnmerged = { fg = c.coral, bold = true },
    NeogitChangeNewFile = { fg = c.teal, bold = true },

    NeogitPopupSectionTitle = { fg = accent, bold = true },
    NeogitPopupBranchName = { fg = c.magenta },
    NeogitPopupBold = { bold = true },
    NeogitPopupSwitchKey = { fg = c.gold },
    NeogitPopupSwitchEnabled = { fg = c.green },
    NeogitPopupSwitchDisabled = { fg = c.subtle },
    NeogitPopupOptionKey = { fg = c.gold },
    NeogitPopupOptionEnabled = { fg = c.green },
    NeogitPopupOptionDisabled = { fg = c.subtle },
    NeogitPopupConfigKey = { fg = c.gold },
    NeogitPopupConfigEnabled = { fg = c.green },
    NeogitPopupConfigDisabled = { fg = c.subtle },
    NeogitPopupActionKey = { fg = c.gold },
    NeogitPopupActionDisabled = { fg = c.subtle },
  }
end

return M
