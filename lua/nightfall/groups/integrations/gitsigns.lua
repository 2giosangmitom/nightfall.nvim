--- https://github.com/lewis6991/gitsigns.nvim

local U = require("nightfall.utils")

local M = {}

--- The change signs gitsigns draws, and the color of each.
---@private
local KINDS = {
  Add = "green",
  Change = "yellow",
  Delete = "red",
  Changedelete = "orange",
  Topdelete = "red",
  Untracked = "lavender",
}

---@param c NightfallPalette
---@param o NightfallIntegrationOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local result = {
    GitSignsDiffStaged = { fg = c.gray },
    GitSignsNoEOLPreview = { fg = c.gray },
    GitSignsVirtLnum = { fg = c.red },
    GitSignsCurrentLineBlame = { fg = c.subtle, italic = true },
    GitSignsDeleteVirtLn = { fg = c.red, bg = c.diff_delete },
    GitSignsDeleteVirtLnInLine = { bg = U.blend(c.red, c.bg, 0.32) },
    GitSignsAddPreview = { fg = c.green, bg = c.diff_add },
    GitSignsDeletePreview = { fg = c.red, bg = c.diff_delete },
  }

  for kind, name in pairs(KINDS) do
    local fg = c[name]

    result["GitSigns" .. kind] = { fg = fg }
    result["GitSigns" .. kind .. "Nr"] = { fg = fg }
    result["GitSigns" .. kind .. "Cul"] = { fg = fg, bold = true }
    local staged = U.blend(fg, c.gray, 0.6)
    result["GitSignsStaged" .. kind] = { fg = staged }
    result["GitSignsStaged" .. kind .. "Nr"] = { fg = staged }
    result["GitSignsStaged" .. kind .. "Cul"] = { fg = staged, bold = true }
    if kind ~= "Delete" and kind ~= "Topdelete" then
      result["GitSigns" .. kind .. "Ln"] = { bg = U.blend(fg, c.bg, 0.12) }
      result["GitSignsStaged" .. kind .. "Ln"] = { bg = U.blend(staged, c.bg, 0.08) }
    end
    if kind == "Add" or kind == "Change" or kind == "Delete" then
      result["GitSigns" .. kind .. "Inline"] = { bg = U.blend(fg, c.bg, 0.32) }
      result["GitSigns" .. kind .. "LnInline"] = { link = "GitSigns" .. kind .. "Inline" }
    end
  end

  return result
end

return M
