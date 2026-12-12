local expect = MiniTest.expect
local palette = require("nightfall.palette")

local T = MiniTest.new_set()

T["lists every shipped flavor"] = function()
  expect.equality(palette.flavors, { "nightfall", "deeper-night", "maron", "winter" })
end

T["get"] = MiniTest.new_set()

T["get"]["rejects an unknown flavor"] = function()
  -- Intentionally invalid input exercises runtime validation.
  ---@diagnostic disable-next-line: param-type-mismatch
  expect.error(function() palette.get("solarized") end, "unknown flavor")
end

T["get"]["preserves base colors without overrides"] = function()
  local colors = palette.get("nightfall")
  for name, hex in pairs(require("nightfall.palettes.nightfall")) do
    expect.equality(colors[name], hex)
  end
end

T["get"]["derives semantic colors from overrides and accepts explicit semantic overrides"] = function()
  local utils = require("nightfall.utils")
  local colors = palette.get("nightfall", {
    bg = "#101010",
    bg_dim = "#080808",
    border = "#404040",
    bg_selection = "#303030",
    error = "#ff1111",
  })
  expect.equality(colors.bg_float, "#080808")
  expect.equality(colors.bg_popup, "#080808")
  expect.equality(colors.border_muted, utils.blend("#404040", "#101010", 0.6))
  expect.equality(palette.panel_selection(colors, "nightfall"), "#303030")
  expect.equality(colors.error, "#ff1111")
end

T["get"]["applies overrides"] = function() expect.equality(palette.get("nightfall", { bg = "#000000" }).bg, "#000000") end

T["get"]["leaves colors that were not overridden"] = function()
  local defaults = require("nightfall.palettes.nightfall")
  expect.equality(palette.get("nightfall", { bg = "#000000" }).fg, defaults.fg)
end

T["get"]["does not mutate the palette it reads"] = function()
  palette.get("nightfall", { bg = "#000000" })
  expect.equality(require("nightfall.palettes.nightfall").bg, "#141423")
end

--- Every flavor is checked the same way, so the cases are parametrized by name.
T["flavor"] = MiniTest.new_set({
  parametrize = { { "nightfall" }, { "deeper-night" }, { "maron" }, { "winter" } },
})

T["flavor"]["defines the same colors as nightfall"] = function(flavor)
  local reference = vim.tbl_keys(palette.get("nightfall"))
  local keys = vim.tbl_keys(palette.get(flavor))

  table.sort(reference)
  table.sort(keys)
  expect.equality(keys, reference)
end

T["flavor"]["defines every color as a hex string"] = function(flavor)
  for name, hex in pairs(palette.get(flavor)) do
    expect.equality(type(hex) == "string" and hex:match("^#%x%x%x%x%x%x$") ~= nil, true, {
      fail_reason = string.format("%s.%s is %s", flavor, name, vim.inspect(hex)),
    })
  end
end

--- The neutrals every flavor orders from the deepest surface to the brightest
--- foreground. Highlights pick a step by role, so the order has to hold.
local RAMP = {
  "black",
  "bg_dim",
  "bg",
  "bg_alt",
  "surface",
  "overlay",
  "border",
  "subtle",
  "gray",
  "silver",
  "fg",
  "latte",
  "white",
}

--- The relative luminance of a color, as defined by WCAG.
---@param hex string
---@return number
local function luminance(hex)
  local channels = {}
  for index = 1, 3 do
    local value = tonumber(hex:sub(index * 2, index * 2 + 1), 16) / 255
    channels[index] = value <= 0.03928 and value / 12.92 or ((value + 0.055) / 1.055) ^ 2.4
  end

  return 0.2126 * channels[1] + 0.7152 * channels[2] + 0.0722 * channels[3]
end

local function contrast_ratio(foreground, background)
  local first = luminance(foreground) + 0.05
  local second = luminance(background) + 0.05
  return math.max(first, second) / math.min(first, second)
end

T["flavor"]["orders its neutrals from darkest to brightest"] = function(flavor)
  local colors = palette.get(flavor)

  if flavor == "winter" then
    expect.equality(luminance(colors.bg_dim) < luminance(colors.bg), true)
    expect.equality(luminance(colors.bg) < luminance(colors.bg_alt), true)
    expect.equality(luminance(colors.bg_alt) < luminance(colors.surface), true)
    return
  end

  for index = 2, #RAMP do
    local darker, lighter = RAMP[index - 1], RAMP[index]
    expect.equality(luminance(colors[darker]) < luminance(colors[lighter]), true, {
      fail_reason = string.format("%s: %s is not darker than %s", flavor, darker, lighter),
    })
  end
end

T["flavor"]["keeps comments and hues readable on its background"] = function(flavor)
  local colors = palette.get(flavor)
  local background = luminance(colors.bg) + 0.05

  for name, hex in pairs(require("nightfall.palettes." .. flavor)) do
    -- The surfaces are backgrounds themselves, so contrast does not apply.
    if not vim.tbl_contains(RAMP, name) or name == "gray" or name == "silver" then
      local contrast = flavor == "winter" and (background / (luminance(hex) + 0.05))
        or ((luminance(hex) + 0.05) / background)
      local minimum = flavor == "winter" and 6 or 4.5
      expect.equality(contrast >= minimum, true, {
        fail_reason = string.format("%s: %s has too little contrast against the background", flavor, name),
      })
    end
  end
end

T["flavor"]["keeps lazy buttons and float borders readable"] = function(flavor)
  local highlights = require("nightfall.theme").build(flavor, require("nightfall.config").defaults).highlights

  expect.equality(contrast_ratio(highlights.LazyButtonActive.fg, highlights.LazyButtonActive.bg) >= 4.5, true, {
    fail_reason = flavor .. ".LazyButtonActive",
  })
  expect.equality(contrast_ratio(highlights.FloatBorder.fg, highlights.FloatBorder.bg) >= 3, true, {
    fail_reason = flavor .. ".FloatBorder",
  })
end

T["flavor"]["keeps comments readable in visual selections"] = function(flavor)
  local highlights = require("nightfall.theme").build(flavor, require("nightfall.config").defaults).highlights
  local fg = luminance(highlights.Comment.fg) + 0.05
  local bg = luminance(highlights.Visual.bg) + 0.05
  expect.equality(math.max(fg, bg) / math.min(fg, bg) >= 4.5, true)
  expect.equality(highlights.VisualNOS.bg, highlights.Visual.bg)
end

T["flavor"]["keeps unselected completion text and kinds readable"] = function(flavor)
  local highlights = require("nightfall.theme").build(flavor, require("nightfall.config").defaults).highlights
  local groups = {
    "CmpItemAbbr",
    "CmpItemAbbrDeprecated",
    "CmpItemAbbrMatch",
    "CmpItemAbbrMatchFuzzy",
    "CmpItemMenu",
    "BlinkCmpLabel",
    "BlinkCmpLabelDeprecated",
    "BlinkCmpLabelMatch",
    "BlinkCmpLabelDetail",
    "BlinkCmpLabelDescription",
    "BlinkCmpSource",
  }
  for _, kind in ipairs(vim.lsp.protocol.CompletionItemKind) do
    groups[#groups + 1] = "CmpItemKind" .. kind
    groups[#groups + 1] = "BlinkCmpKind" .. kind
  end
  for _, name in ipairs(groups) do
    local fg = luminance(highlights[name].fg) + 0.05
    local menu = vim.startswith(name, "BlinkCmp") and highlights.BlinkCmpMenu or highlights.Pmenu
    local bg = luminance(menu.bg) + 0.05
    expect.equality(math.max(fg, bg) / math.min(fg, bg) >= 4.5, true, {
      fail_reason = string.format("%s: %s on its menu", flavor, name),
    })
  end
end

T["flavor"]["uses a solid readable completion selection even with transparency"] = function(flavor)
  local colors = palette.get(flavor)
  local accent = palette.accent(colors, flavor)
  local on_accent = palette.on_accent(colors, flavor)
  local fg = luminance(on_accent) + 0.05
  local bg = luminance(accent) + 0.05
  expect.equality(math.max(fg, bg) / math.min(fg, bg) >= 4.5, true)

  for _, transparent in ipairs({ false, true }) do
    local opts = vim.tbl_deep_extend("force", require("nightfall.config").defaults, { transparent = transparent })
    local highlights = require("nightfall.theme").build(flavor, opts).highlights
    expect.equality(highlights.PmenuSel, { fg = on_accent, bg = accent, bold = true, blend = 0 })
    for _, name in ipairs({ "CmpSel", "BlinkCmpMenuSelection", "PmenuKindSel", "PmenuExtraSel" }) do
      expect.equality(highlights[name], { link = "PmenuSel" })
    end
    expect.equality(highlights.PmenuMatchSel.fg, on_accent)
    expect.equality(highlights.PmenuMatchSel.bg, accent)
    expect.equality(highlights.PmenuMatchSel.blend, 0)
  end
end

T["flavor"]["uses readable picker and sidebar selections"] = function(flavor)
  local colors = palette.get(flavor)
  local highlights = require("nightfall.theme").build(flavor, require("nightfall.config").defaults).highlights
  local selection = palette.panel_selection(colors, flavor)
  expect.no_equality(selection, colors.bg_dim)
  for _, name in ipairs({
    "TelescopeSelection",
    "SnacksPickerListCursorLine",
    "FzfLuaFzfCursorLine",
    "NvimTreeCursorLine",
    "NeoTreeCursorLine",
    "DiffviewCursorLine",
    "AerialLine",
    "MiniFilesCursorLine",
    "MiniPickMatchCurrent",
    "NeogitCursorLine",
  }) do
    expect.equality(highlights[name].bg, selection)
  end
  for _, hex in ipairs({ colors.fg, colors.latte, palette.accent(colors, flavor), colors.green, colors.red }) do
    local fg = luminance(hex) + 0.05
    local bg = luminance(selection) + 0.05
    expect.equality(math.max(fg, bg) / math.min(fg, bg) >= 4.5, true)
  end
end

T["flavor"]["has a colors file and a lualine theme"] = function(flavor)
  expect.equality(vim.fn.filereadable("colors/" .. flavor .. ".lua"), 1)
  expect.equality(vim.fn.filereadable("lua/lualine/themes/" .. flavor .. ".lua"), 1)
end

T["resolve"] = MiniTest.new_set()

T["resolve"]["works without overrides"] = function()
  expect.equality(palette.resolve("nightfall", {}), palette.get("nightfall"))
end

T["resolve"]["lets flavor overrides win over global ones"] = function()
  local opts = {
    color_overrides = {
      all = { fg = "#010203", bg = "#040506" },
      winter = { bg = "#070809" },
    },
  }
  local before = vim.deepcopy(opts)
  expect.equality(palette.resolve("winter", opts).fg, "#010203")
  expect.equality(palette.resolve("winter", opts).bg, "#070809")
  expect.equality(palette.resolve("maron", opts).bg, "#040506")
  expect.equality(opts, before)
end

T["flavor"]["reads its accent and foreground from the supplied palette"] = function(flavor)
  local colors = palette.get(flavor, {
    purple = "#010203",
    sky = "#040506",
    lavender = "#070809",
    blue = "#101112",
    black = "#131415",
    bg = "#161718",
  })
  local accents = {
    nightfall = "#010203",
    ["deeper-night"] = "#040506",
    maron = "#070809",
    winter = "#101112",
  }
  expect.equality(palette.accent(colors, flavor), accents[flavor])
  expect.equality(palette.on_accent(colors, flavor), flavor == "winter" and "#161718" or "#131415")
end

return T
