# Nightfall.nvim

A Dracula-inspired colorscheme for Neovim.

## Preview

<details open>
<summary>Screenshots</summary>

### Nightfall

![Nightfall](https://i.imgur.com/X9QgIgQ.png)

### Deeper Night

![Deeper Night](https://i.imgur.com/Vk1LLmb.png)

### Maron

![Maron](https://i.imgur.com/BcEg3gJ.png)

### Winter

![Winter](https://i.imgur.com/wGqgYG0.png)

</details>

## Installation

`setup()` is optional unless you want to change the defaults. If used, call it before `:colorscheme`.

<details open>
<summary>lazy.nvim</summary>

```lua
{
  "2giosangmitom/nightfall.nvim",
  lazy = false,
  priority = 1000,
  opts = {},
  config = function(_, opts)
    require("nightfall").setup(opts)
    vim.cmd.colorscheme("nightfall")
  end,
}
```

</details>

<details>
<summary>mini.deps</summary>

```lua
local add, now = MiniDeps.add, MiniDeps.now

add({ source = "2giosangmitom/nightfall.nvim" })

now(function()
  require("nightfall").setup({})
  vim.cmd.colorscheme("nightfall")
end)
```

</details>

<details>
<summary>vim.pack (Neovim 0.12+)</summary>

```lua
vim.pack.add({
  "https://github.com/2giosangmitom/nightfall.nvim",
})

require("nightfall").setup({})
vim.cmd.colorscheme("nightfall")
```

</details>

## Configuration

Default options:

```lua
require("nightfall").setup({
  transparent = false,
  terminal_colors = true,
  dim_inactive = false,
  default_integrations = true,

  styles = {
    comments = { italic = true },
    keywords = { italic = true },
  },

  integrations = {
    telescope = { enabled = true, style = "bordered" },
    treesitter = { enabled = true, context = true },
    flash = { enabled = true },
  },

  color_overrides = {},
  highlight_overrides = {},
})
```

See `:h nightfall-config` for the full list of options and integrations.

## Integrations

Integrations are enabled by default and can be configured individually.

```lua
require("nightfall").setup({
  integrations = {
    flash = { enabled = false },
    telescope = {
      enabled = true,
      style = "borderless",
    },
  },
})
```

To start with no integrations and enable only the ones you use:

```lua
require("nightfall").setup({
  default_integrations = false,

  integrations = {
    treesitter = {
      enabled = true,
      context = true,
    },
    native_lsp = {
      enabled = true,
      semantic_tokens = true,
    },
  },
})
```

## Overrides

```lua
require("nightfall").setup({
  -- Replace palette colors first.
  color_overrides = {
    all = { fg = "#ffffff" }, -- every flavor
    nightfall = { bg = "#0b0b14" }, -- one flavor only
  },
  highlight_overrides = {
    all = { Normal = { bg = "#120809" } }, -- static table
    -- Function receives palette; wins over `all`.
    nightfall = function(colors)
      return { Comment = { fg = colors.teal, italic = false } }
    end,
  },
})
```

See `:h nightfall-config` for details.

## lualine

Nightfall ships matching lualine themes.

```lua
require("lualine").setup({
  options = {
    theme = "nightfall",
  },
})
```

## Extras

Matching themes for other tools are available under `extras/`.

| Tool | File | Usage |
| --- | --- | --- |
| [Alacritty](https://alacritty.org) | `extras/alacritty/<flavor>.toml` | Import the theme in `alacritty.toml`. |
| [bottom](https://bottom.pages.dev/stable/configuration/config-file/styling/) | `extras/bottom/<flavor>.toml` | Merge the `[styles]` tables into `bottom.toml`, or use `btm -C <file>` with the theme alone. |
| [kitty](https://sw.kovidgoyal.net/kitty/kittens/themes/) | `extras/kitty/<flavor>.conf` | Add `include <file>` to `kitty.conf`, or copy into `~/.config/kitty/themes/` and select with `kitten themes`. |
| [lazygit](https://github.com/jesseduffield/lazygit) | `extras/lazygit/<flavor>.yaml` | Merge the theme into your lazygit configuration. |
| [niri](https://niri-wm.github.io/niri/Configuration:-Include.html) | `extras/niri/<flavor>.kdl` | Add `include "<file>"` after the layout and overview settings in `config.kdl`. |
| [Noctalia](https://docs.noctalia.dev/noctalia/theming/palette/) | `extras/noctalia/<flavor>.json` | Copy to `~/.config/noctalia/palettes/` and select the custom palette in the theme settings. |
| [yazi](https://yazi-rs.github.io/docs/configuration/theme/) | `extras/yazi/<flavor>.toml` | Copy or merge into `~/.config/yazi/theme.toml` and use the matching terminal theme. |

Replace `<flavor>` with `nightfall`, `deeper-night`, `maron` or `winter`, and
`<file>` with the path to the chosen theme file. Noctalia uses palette format 2
and keeps the selected flavor in both modes. Select light mode for `winter`.
The niri include changes colors while preserving layout sizes and toggles.
The kitty background differs from the editor background by one RGB step so
Neovim stays opaque when kitty's `background_opacity` is below `1` and
Nightfall's `transparent` option is disabled.

## Contributing

Issues and pull requests are welcome.

Install the development tools and list the available tasks with [mise](https://mise.jdx.dev/):

```sh
mise install
mise tasks
mise run ci
```

Run `mise run test-file tests/test_theme.lua` for a single test file, or
`mise run generate` to regenerate the documentation and extras.

Thanks to all the amazing [contributors](https://github.com/2giosangmitom/nightfall.nvim/graphs/contributors) 💛

[![Contributors](https://contrib.rocks/image?repo=2giosangmitom/nightfall.nvim)](https://github.com/2giosangmitom/nightfall.nvim/graphs/contributors)
