--- The lazygit theme, a YAML file where every color is a list of one or more
--- values. The extra values are attributes such as `bold`, which lazygit reads
--- from the same list as the color itself.

local color = require("nightfall.color")
local palette = require("nightfall.palette")

--- A `name:` key and its values, indented to sit under `gui.theme`.
---@param name string
---@param values string[] A color, optionally followed by attributes.
---@return string[]
---@private
local function entry(name, values)
  local lines = { "    " .. name .. ":" }

  for _, value in ipairs(values) do
    lines[#lines + 1] = string.format('      - "%s"', value)
  end

  return lines
end

---@param c NightfallPalette
---@param flavor NightfallFlavor
---@return string[]
return function(c, flavor)
  local accent = palette.accent(c, flavor)

  -- On the light flavor `border` and `overlay` sit too close to `bg` to read in
  -- lazygit, where they carry whole frames and selections rather than thin
  -- separators, so step each role one notch further from the background.
  local light = flavor == "winter"
  local inactive_border = light and c.subtle or c.border
  local selected_line = light and color.blend(accent, c.bg, 0.3) or c.overlay
  local inactive_selected_line = light and c.overlay or c.border

  local lines = { "gui:", '  nerdFontsVersion: "3"', "  border: rounded", "  theme:" }

  local theme = {
    { "activeBorderColor", { accent, "bold" } },
    { "inactiveBorderColor", { inactive_border } },
    { "searchingActiveBorderColor", { c.teal } },
    { "optionsTextColor", { c.cyan } },
    { "selectedLineBgColor", { selected_line } },
    { "inactiveViewSelectedLineBgColor", { inactive_selected_line } },
    { "defaultFgColor", { c.fg } },
    { "cherryPickedCommitBgColor", { c.bg } },
    { "cherryPickedCommitFgColor", { c.rose } },
    { "markedBaseCommitBgColor", { c.bg } },
    { "markedBaseCommitFgColor", { c.gold } },
    { "unstagedChangesColor", { c.red } },
  }

  for _, item in ipairs(theme) do
    vim.list_extend(lines, entry(item[1], item[2]))
  end

  lines[#lines + 1] = ""
  return lines
end
