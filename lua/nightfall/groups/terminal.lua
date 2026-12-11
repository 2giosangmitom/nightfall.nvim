--- Shared ANSI colors for `:terminal` and terminal extras.

local M = {}

--- Palette keys for the 16 ANSI slots, including distinct bright colors.
---@param colors NightfallPalette
---@return string[] Sixteen `#RRGGBB` strings, normal slots then bright ones.
function M.ansi(colors)
  return {
    -- Normal
    colors.black,
    colors.red,
    colors.green,
    colors.yellow,
    colors.sky,
    colors.purple,
    colors.cyan,
    colors.silver,

    -- Bright
    colors.subtle,
    colors.coral,
    colors.lime,
    colors.gold,
    colors.blue,
    colors.magenta,
    colors.teal,
    colors.white,
  }
end

---@param colors NightfallPalette
---@return table<string,string> `terminal_color_*` globals and their values.
function M.get(colors)
  local result = {}
  for index, hex in ipairs(M.ansi(colors)) do
    result["terminal_color_" .. (index - 1)] = hex
  end
  return result
end

return M
