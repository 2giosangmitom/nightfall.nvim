--- Set `theme` to your flavor name:
--- >lua
---   require("lualine").setup({ options = { theme = "nightfall" } })
--- <
---@tag nightfall-lualine
---@toc_entry Lualine

local utils = require("nightfall.utils")
local config = require("nightfall.config")
local palette = require("nightfall.palette")

local M = {}

--- Build the lualine theme for a flavor.
---@param flavor NightfallFlavor
---@return table A table of lualine mode sections.
function M.get(flavor)
  local vary_color = utils.vary_color(flavor)
  local o = config.get()
  local c = palette.resolve(flavor, o)
  local fg = palette.on_accent(c, flavor)
  local bg = utils.background(c.bg_statusline, o.transparent)
  local inactive_fg = o.dim_inactive and c.subtle or c.gray
  local modes = {
    normal = palette.accent(c, flavor),
    insert = vary_color(c.green, { ["deeper-night"] = c.teal, winter = c.teal }),
    visual = vary_color(c.magenta, { nightfall = c.pink, winter = c.lavender }),
    command = vary_color(c.gold, { winter = c.purple }),
    terminal = c.cyan,
    replace = c.coral,
  }
  local theme = {
    inactive = {
      a = { fg = inactive_fg, bg = bg },
      b = { fg = inactive_fg, bg = bg },
      c = { fg = inactive_fg, bg = bg },
    },
  }

  for mode, accent in pairs(modes) do
    theme[mode] = {
      a = { fg = fg, bg = accent },
      b = { fg = accent, bg = c.surface },
    }
  end

  -- Only normal mode defines section `c`; lualine reuses it for every mode.
  theme.normal.c = { fg = c.silver, bg = bg }

  return theme
end

return M
