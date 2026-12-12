local expect = MiniTest.expect
local config = require("nightfall.config")
local theme = require("nightfall.theme")

local T = MiniTest.new_set({
  hooks = { post_case = function() config.setup({}) end },
})

T["merges global highlight overrides with a flavor callback"] = function()
  config.setup({
    highlight_overrides = {
      all = { Normal = { fg = "#112233", bg = "#223344" }, Comment = { italic = false } },
      nightfall = function(colors) return { Normal = { bg = colors.red } } end,
    },
  })

  local opts = config.get()
  local highlights = theme.build("nightfall", opts).highlights
  expect.equality(highlights.Normal.fg, "#112233")
  expect.equality(highlights.Normal.bg, require("nightfall.palettes.nightfall").red)
  expect.equality(highlights.Comment.italic, false)
  expect.equality(theme.build("maron", opts).highlights.Normal.bg, "#223344")
end

T["applies global and flavor color overrides to highlights"] = function()
  config.setup({
    color_overrides = {
      all = { fg = "#112233", bg = "#223344", bg_dim = "#334455" },
      nightfall = { bg = "#445566" },
    },
  })

  local opts = config.get()
  local highlights = theme.build("nightfall", opts).highlights
  expect.equality(highlights.Normal.fg, "#112233")
  expect.equality(highlights.Normal.bg, "#445566")
  expect.equality(highlights.NormalFloat.bg, "#334455")
  expect.equality(theme.build("maron", opts).highlights.Normal.bg, "#223344")
end

return T
