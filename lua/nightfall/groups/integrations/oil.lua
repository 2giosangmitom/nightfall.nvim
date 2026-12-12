--- https://github.com/stevearc/oil.nvim

local palette = require("nightfall.palette")

local M = {}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local accent = palette.accent(c, flavor)

  return {
    OilDir = { fg = accent, bold = true },
    OilDirIcon = { fg = accent },
    OilFile = { fg = c.fg },
    OilLink = { fg = c.cyan, italic = true },
    OilLinkTarget = { fg = c.gray, italic = true },
    OilSocket = { fg = c.magenta },
    OilHidden = { fg = c.subtle },
    OilEmpty = { fg = c.gray },
    OilDirHidden = { fg = c.gray, bold = true },
    OilSocketHidden = { fg = c.gray },
    OilFileHidden = { fg = c.gray },
    OilOrphanLink = { fg = c.red, italic = true },
    OilLinkHidden = { fg = c.gray, italic = true },
    OilOrphanLinkHidden = { fg = c.red, italic = true },
    OilOrphanLinkTarget = { fg = c.red, italic = true },
    OilLinkTargetHidden = { fg = c.gray, italic = true },
    OilOrphanLinkTargetHidden = { fg = c.red, italic = true },

    OilCreate = { fg = c.green },
    OilCopy = { fg = c.sky },
    OilMove = { fg = c.yellow },
    OilChange = { fg = c.gold },
    OilDelete = { fg = c.red },
    OilPurge = { fg = c.red, bold = true },
    OilTrash = { fg = c.orange },
    OilTrashSourcePath = { fg = c.gray },
    OilRestore = { fg = c.teal },
  }
end

return M
