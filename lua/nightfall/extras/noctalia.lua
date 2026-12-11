local palette = require("nightfall.palette")
local terminal = require("nightfall.groups.terminal")

local SLOTS = { "black", "red", "green", "yellow", "blue", "magenta", "cyan", "white" }

---@param c NightfallPalette
---@param flavor NightfallFlavor
---@return string[]
return function(c, flavor)
  local accent = palette.accent(c, flavor)
  local on_accent = palette.on_accent(c, flavor)
  local roles = {
    { "primary", accent },
    { "on_primary", on_accent },
    { "secondary", c.cyan },
    { "on_secondary", on_accent },
    { "tertiary", c.rose },
    { "on_tertiary", on_accent },
    { "error", c.red },
    { "on_error", on_accent },
    { "surface", c.bg },
    { "on_surface", c.fg },
    { "surface_container", c.surface },
    { "on_surface_variant", c.silver },
    { "outline_variant", c.border },
    { "shadow", c.black },
    { "hover", c.overlay },
    { "on_hover", c.fg },
  }

  local lines = {}
  for _, role in ipairs(roles) do
    lines[#lines + 1] = string.format('    "%s": "%s",', role[1], role[2])
  end

  vim.list_extend(lines, {
    '    "terminal": {',
    string.format('      "background": "%s",', c.bg),
    string.format('      "foreground": "%s",', c.fg),
    string.format('      "cursor": "%s",', c.fg),
    string.format('      "cursor_text": "%s",', c.bg),
    string.format('      "selection_bg": "%s",', c.overlay),
    string.format('      "selection_fg": "%s",', c.fg),
  })

  local ansi = terminal.ansi(c)
  for index, name in ipairs({ "normal", "bright" }) do
    lines[#lines + 1] = string.format('      "%s": {', name)
    for offset, slot in ipairs(SLOTS) do
      local comma = offset < #SLOTS and "," or ""
      lines[#lines + 1] = string.format('        "%s": "%s"%s', slot, ansi[(index - 1) * #SLOTS + offset], comma)
    end
    lines[#lines + 1] = index == 1 and "      }," or "      }"
  end

  lines[#lines + 1] = "    }"

  -- Both modes keep the selected flavor, including when rendering templates.
  local result = { "{", '  "version": 2,', '  "base": "Nightfall",', '  "dark": {' }
  vim.list_extend(result, lines)
  vim.list_extend(result, { "  },", '  "light": {' })
  vim.list_extend(result, lines)
  vim.list_extend(result, { "  }", "}" })
  return result
end
