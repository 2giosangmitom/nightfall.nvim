--- https://github.com/sindrets/diffview.nvim

local U = require("nightfall.utils")
local palette = require("nightfall.palette")

local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local accent = palette.accent(c, flavor)

  return {
    DiffviewNormal = { fg = c.fg, bg = U.background(c.bg_sidebar, o.transparent) },
    DiffviewCursorLine = { bg = c.bg_selection },
    DiffviewWinSeparator = {
      fg = U.vary_color(flavor)(c.border, { winter = c.border_muted }),
      bg = U.background(c.bg_sidebar, o.transparent),
    },
    DiffviewNonText = { fg = c.subtle },
    DiffviewDim1 = { fg = c.subtle },
    DiffviewReference = { fg = c.magenta, bold = true },
    DiffviewHash = { fg = c.gray },
    DiffviewSecondary = { fg = c.teal },

    DiffviewFolderName = { fg = accent },
    DiffviewFolderSign = { fg = c.border },
    DiffviewFilePanelTitle = { fg = accent, bold = true },
    DiffviewFilePanelCounter = { fg = c.gold, bold = true },
    DiffviewFilePanelFileName = { fg = c.fg },
    DiffviewFilePanelPath = { fg = c.gray },
    DiffviewFilePanelRootPath = { fg = c.gray, bold = true },
    DiffviewFilePanelSelected = { fg = accent, bold = true },
    DiffviewFilePanelInsertions = { fg = c.green },
    DiffviewFilePanelDeletions = { fg = c.red },
    DiffviewFilePanelConflicts = { fg = c.orange },

    DiffviewStatusAdded = { fg = c.green },
    DiffviewStatusModified = { fg = c.yellow },
    DiffviewStatusRenamed = { fg = c.sky },
    DiffviewStatusCopied = { fg = c.lavender },
    DiffviewStatusDeleted = { fg = c.red },
    DiffviewStatusUntracked = { fg = c.teal },
    DiffviewStatusIgnored = { fg = c.subtle },
    DiffviewStatusUnmerged = { fg = c.orange },
    DiffviewStatusUnknown = { fg = c.subtle },
    DiffviewStatusBroken = { fg = c.red, bold = true },
    DiffviewStatusTypeChanged = { fg = c.magenta },
  }
end

return M
