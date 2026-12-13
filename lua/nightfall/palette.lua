--- Palette keys for `color_overrides`.
---@tag nightfall-palette
---@toc_entry Palettes

local utils = require("nightfall.utils")

local M = {}

---@alias NightfallFlavor "nightfall"|"deeper-night"|"maron"|"winter"

---@tag NightfallBasePalette
---@class NightfallBasePalette
--- Backgrounds
---@field bg_dim string Recessed background, for sidebars and floats.
---@field bg string The editor background.
---@field bg_alt string One step above `bg`, for the cursor line and folds.
---@field surface string Raised panels, such as the popup menu and the tabline.
---@field overlay string Selections and emphasized surfaces.
---@field border string Window separators, indent guides and float borders.
--- Foregrounds
---@field black string Near black, for text drawn on top of a hue.
---@field subtle string Line numbers, listchars and other background UI.
---@field gray string Comments and disabled text.
---@field silver string Muted but readable text.
---@field fg string The default foreground.
---@field latte string Emphasised text, brighter than `fg`.
---@field white string The brightest foreground.
--- Hues
---@field red string
---@field coral string
---@field rose string
---@field pink string
---@field magenta string
---@field purple string
---@field lavender string
---@field blue string
---@field sky string
---@field cyan string
---@field teal string
---@field green string
---@field lime string
---@field yellow string
---@field cream string
---@field gold string
---@field orange string
---@field peach string
---@field sand string

---@tag NightfallPalette
---@class NightfallPalette: NightfallBasePalette
---@field bg_float string Background for floating windows and documentation.
---@field bg_popup string Background for completion menus.
---@field bg_prompt string Raised background for picker prompts.
---@field bg_sidebar string Background for sidebars.
---@field bg_statusline string Background for status and tab lines.
---@field bg_highlight string Background for the cursor line and highlighted rows.
---@field bg_selection string Background for selected picker and sidebar rows.
---@field bg_visual string Background for visual selections.
---@field bg_search string Background for search matches.
---@field border_highlight string More visible border for focused floating windows.
---@field border_muted string Subtle border color for indent guides.
--- Semantic colors
---@field error string Error foreground.
---@field warning string Warning foreground.
---@field info string Information foreground.
---@field hint string Hint foreground.
---@field diff_add string Added-line background.
---@field diff_change string Changed-line background.
---@field diff_delete string Deleted-line background.
---@field diff_text string Changed-text background.

--- Available flavor names.
---@type NightfallFlavor[]
M.flavors = { "nightfall", "deeper-night", "maron", "winter" }

--- Get a palette with optional color overrides.
---@param flavor NightfallFlavor Which flavor to read.
---@param overrides? table<string,string> Colors replacing the flavor's own.
---@return NightfallPalette
function M.get(flavor, overrides)
  if not vim.tbl_contains(M.flavors, flavor) then
    local known = table.concat(M.flavors, ", ")
    error(string.format("nightfall: unknown flavor %q, expected one of %s", flavor, known), 2)
  end

  local colors = vim.tbl_extend("force", require("nightfall.palettes." .. flavor), overrides or {})
  local vary_color = utils.vary_color(flavor)
  local accent = M.accent(colors, flavor)
  local border_alpha = vary_color(0.55, { winter = 1 })
  local function wash(hex, amount) return utils.blend(hex, colors.bg, amount) end

  local semantic = {
    bg_float = colors.bg_dim,
    bg_popup = vary_color(colors.bg_dim, { winter = colors.surface }),
    bg_prompt = colors.surface,
    bg_sidebar = colors.bg_dim,
    bg_statusline = colors.bg_dim,
    bg_highlight = vary_color(colors.bg_alt, { winter = wash(colors.blue, 0.075) }),
    bg_selection = vary_color(colors.bg_alt, { winter = colors.overlay }),
    bg_visual = vary_color(wash(colors.overlay, 0.9), { maron = wash(colors.overlay, 0.8), winter = colors.overlay }),
    bg_search = vary_color(colors.cream, { maron = colors.lime, winter = colors.gold }),
    border_highlight = utils.blend(accent, colors.border, border_alpha),
    border_muted = utils.blend(colors.border, colors.bg, vary_color(0.6, { winter = 0.65 })),
    error = colors.red,
    warning = colors.yellow,
    info = vary_color(colors.sky, { maron = colors.purple }),
    hint = colors.cyan,
    diff_add = wash(colors.green, vary_color(0.16, { winter = 0.12 })),
    diff_change = wash(colors.yellow, 0.12),
    diff_delete = wash(colors.red, vary_color(0.16, { winter = 0.12 })),
    diff_text = wash(colors.blue, vary_color(0.3, { winter = 0.18 })),
  }

  return vim.tbl_extend("force", colors, semantic, overrides or {})
end

--- Get a palette with global and flavor-specific overrides.
---@param flavor NightfallFlavor
---@param opts NightfallOptions
---@return NightfallPalette
function M.resolve(flavor, opts)
  local overrides = opts.color_overrides or {}
  return M.get(flavor, vim.tbl_extend("force", overrides.all or {}, overrides[flavor] or {}))
end

--- Get the flavor's accent color.
---@param colors NightfallBasePalette
---@param flavor NightfallFlavor
---@return string
function M.accent(colors, flavor)
  local vary_color = utils.vary_color(flavor)
  return vary_color(colors.sky, { nightfall = colors.purple, maron = colors.lavender, winter = colors.blue })
end

--- Get the foreground color for accent backgrounds.
---@param colors NightfallBasePalette
---@param flavor NightfallFlavor
---@return string
function M.on_accent(colors, flavor)
  local vary_color = utils.vary_color(flavor)
  return vary_color(colors.black, { winter = colors.bg })
end

--- Get the current row background for pickers and sidebars.
---@param colors NightfallPalette
---@param flavor NightfallFlavor
---@return string
function M.panel_selection(colors, flavor)
  return colors.bg_selection or utils.vary_color(flavor)(colors.bg_alt, { winter = colors.overlay })
end

return M
