--- https://github.com/nvim-telescope/telescope.nvim

local U = require("nightfall.utils")
local palette = require("nightfall.palette")

local M = {}

---@class NightfallTelescopeOptions: NightfallIntegrationOptions, NightfallPickerConfig

---@param c NightfallPalette
---@param o NightfallTelescopeOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local accent = palette.accent(c, flavor)
  local on_accent = palette.on_accent(c, flavor)
  local selection = c.bg_selection
  local sunken = U.background(c.bg_float, o.transparent)
  local prompt_bg = U.background(c.bg_prompt, o.transparent)

  local styles = {
    bordered = {
      TelescopeNormal = { link = "NormalFloat" },
      TelescopeBorder = { link = "FloatBorder" },
      TelescopePromptNormal = { link = "NormalFloat" },
      TelescopePromptBorder = { link = "FloatBorder" },
      TelescopePromptTitle = { fg = accent, bold = true },
      TelescopeResultsTitle = { fg = c.teal, bold = true },
      TelescopePreviewTitle = { fg = c.green, bold = true },
    },
    borderless = {
      TelescopeNormal = { fg = c.fg, bg = sunken },
      TelescopeBorder = { fg = sunken, bg = sunken },
      TelescopePromptNormal = { fg = c.fg, bg = prompt_bg },
      TelescopePromptBorder = { fg = prompt_bg, bg = prompt_bg },
      TelescopePromptTitle = { fg = on_accent, bg = accent, bold = true },
      TelescopeResultsTitle = { fg = on_accent, bg = c.teal, bold = true },
      TelescopePreviewTitle = { fg = on_accent, bg = c.green, bold = true },
    },
  }

  local style = styles[o.style or "bordered"]
  if not style then
    error(string.format("nightfall: unknown telescope style %q, expected 'bordered' or 'borderless'", o.style), 0)
  end

  return vim.tbl_extend("error", {
    TelescopeMatching = { fg = accent, bold = true },
    TelescopeSelection = { fg = c.latte, bg = selection, bold = true },
    TelescopeSelectionCaret = { fg = accent, bg = selection },
    TelescopeMultiSelection = { fg = c.teal, bg = selection },
    TelescopeMultiIcon = { fg = c.teal },
    TelescopePromptPrefix = { fg = accent },
    TelescopePromptCounter = { fg = c.gray },
    TelescopeResultsComment = { link = "Comment" },
    TelescopeResultsDiffAdd = { fg = c.green },
    TelescopeResultsDiffChange = { fg = c.yellow },
    TelescopeResultsDiffDelete = { fg = c.red },
    TelescopeResultsDiffUntracked = { fg = c.gray },
    TelescopeTitle = { fg = accent, bold = true },
  }, style)
end

return M
