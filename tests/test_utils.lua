local expect = MiniTest.expect
local utils = require("nightfall.utils")
local palette = require("nightfall.palette")

local T = MiniTest.new_set()

T["vary_color"] = MiniTest.new_set({
  parametrize = { { "nightfall" }, { "deeper-night" }, { "maron" }, { "winter" } },
})

T["vary_color"]["falls back to the default when there is no override"] = function(flavor)
  local vary_color = utils.vary_color(flavor)
  expect.equality(vary_color("#123456", {}), "#123456")
end

T["vary_color"]["selects the current flavor's overridden palette color"] = function(flavor)
  local c = palette.get(flavor, { blue = "#112233", cyan = "#223344", gold = "#334455", green = "#445566" })
  local colors = { nightfall = c.cyan, ["deeper-night"] = c.gold, maron = c.green, winter = c.blue }
  local vary_color = utils.vary_color(flavor)
  expect.equality(vary_color(c.fg, colors), colors[flavor])
end

T["keeps flavor selectors independent"] = function()
  local nightfall = utils.vary_color("nightfall")
  local winter = utils.vary_color("winter")
  local variants = { winter = "#ffffff" }
  expect.equality(nightfall("#000000", variants), "#000000")
  expect.equality(winter("#000000", variants), "#ffffff")
  expect.equality(nightfall("#000000", variants), "#000000")
end

return T
