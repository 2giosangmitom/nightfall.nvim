local palette = require("nightfall.palette")
local toml = require("nightfall.extras.toml")

---@param c NightfallPalette
---@param flavor NightfallFlavor
---@return string[]
return function(c, flavor)
  local accent = palette.accent(c, flavor)
  local series = { c.purple, c.gold, c.cyan, c.green, c.sky, c.rose, c.orange, c.teal }
  local border = flavor == "winter" and c.subtle or c.border

  return toml.sections({
    {
      "styles.cpu",
      {
        { "all_entry_colour", c.fg },
        { "avg_entry_colour", accent },
        { "cpu_core_colours", series },
      },
    },
    { "styles.temp_graph", { { "temp_graph_colour_styles", series } } },
    {
      "styles.memory",
      {
        { "ram_colour", c.magenta },
        { "cache_colour", c.teal },
        { "swap_colour", c.gold },
        { "arc_colour", c.cyan },
        { "gpu_colours", series },
      },
    },
    {
      "styles.network",
      {
        { "rx_colour", c.green },
        { "tx_colour", c.sky },
        { "rx_total_colour", c.green },
        { "tx_total_colour", c.sky },
      },
    },
    {
      "styles.battery",
      {
        { "high_battery_colour", c.green },
        { "medium_battery_colour", c.gold },
        { "low_battery_colour", c.red },
      },
    },
    { "styles.tables", { { "headers", { colour = accent, bold = true } } } },
    { "styles.graphs", { { "graph_colour", c.gray }, { "legend_text", c.silver } } },
    {
      "styles.widgets",
      {
        { "border_colour", border },
        { "selected_border_colour", accent },
        { "widget_title", c.silver },
        { "text", c.fg },
        { "selected_text", { colour = palette.on_accent(c, flavor), bg_colour = accent } },
        { "disabled_text", c.gray },
        { "bg_colour", c.bg },
        { "thread_text", c.teal },
      },
    },
  })
end
