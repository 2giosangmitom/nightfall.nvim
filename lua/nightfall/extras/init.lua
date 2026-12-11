--- Generate extras with `mise run extras`.
--- To add a tool, write a renderer and register it in `M.targets`.

local config = require("nightfall.config")
local output = require("nightfall.extras.output")
local palette = require("nightfall.palette")

local M = {}

---@class NightfallExtraTarget
---@field dir string Directory under `extras/`.
---@field extension string Extension of the generated files.
---@field comment? string The format's line comment marker, if supported.
---@field render fun(colors: NightfallPalette, flavor: NightfallFlavor): string[] The body of one file.

---@type NightfallExtraTarget[]
M.targets = {
  { dir = "alacritty", extension = "toml", comment = "#", render = require("nightfall.extras.alacritty") },
  { dir = "bottom", extension = "toml", comment = "#", render = require("nightfall.extras.bottom") },
  { dir = "kitty", extension = "conf", comment = "#", render = require("nightfall.extras.kitty") },
  { dir = "lazygit", extension = "yaml", comment = "#", render = require("nightfall.extras.lazygit") },
  { dir = "niri", extension = "kdl", comment = "//", render = require("nightfall.extras.niri") },
  { dir = "noctalia", extension = "json", render = require("nightfall.extras.noctalia") },
  { dir = "yazi", extension = "toml", comment = "#", render = require("nightfall.extras.yazi") },
}

function M.generate()
  for _, flavor in ipairs(palette.flavors) do
    local colors = palette.resolve(flavor, config.get())

    for _, target in ipairs(M.targets) do
      local path = string.format("extras/%s/%s.%s", target.dir, flavor, target.extension)
      local lines = target.comment and output.header(target.comment, flavor) or {}

      vim.list_extend(lines, target.render(colors, flavor))
      output.write(path, lines)
      print("wrote " .. path)
    end
  end
end

return M
