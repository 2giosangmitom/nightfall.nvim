local palette = require("nightfall.palette")
local terminal = require("nightfall.groups.terminal")

---@param c NightfallPalette
---@param flavor NightfallFlavor
---@return string[]
return function(c, flavor)
  local accent = palette.accent(c, flavor)
  -- Kitty applies opacity to cells matching its default background, including
  -- explicitly colored cells. Shift blue by one so opaque Neovim stays opaque.
  local blue = tonumber(c.bg:sub(6, 7), 16)
  local background = string.format("%s%02x", c.bg:sub(1, 5), blue == 255 and blue - 1 or blue + 1)
  local entries = {
    { "foreground", c.fg },
    { "background", background },
    { "selection_foreground", c.fg },
    { "selection_background", c.overlay },
    { "cursor", c.fg },
    { "cursor_text_color", c.bg },
    { "url_color", c.cyan },
    { "active_border_color", accent },
    { "inactive_border_color", c.border },
    { "bell_border_color", c.red },
    { "active_tab_foreground", palette.on_accent(c, flavor) },
    { "active_tab_background", accent },
    { "inactive_tab_foreground", c.silver },
    { "inactive_tab_background", c.surface },
    { "tab_bar_background", c.bg_dim },
    { "mark1_foreground", c.bg },
    { "mark1_background", c.cyan },
    { "mark2_foreground", c.bg },
    { "mark2_background", c.gold },
    { "mark3_foreground", c.bg },
    { "mark3_background", c.magenta },
  }
  local lines = {}
  for _, entry in ipairs(entries) do
    lines[#lines + 1] = string.format("%-24s %s", entry[1], entry[2])
  end

  lines[#lines + 1] = ""
  for index, hex in ipairs(terminal.ansi(c)) do
    lines[#lines + 1] = string.format("%-24s %s", "color" .. (index - 1), hex)
  end

  return lines
end
