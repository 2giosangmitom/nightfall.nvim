# Nightfall.nvim

A Dracula-inspired colorscheme for Neovim.

## Preview

<table width="100%">
  <tr>
    <th>Nightfall</th>
    <th>Deeper Night</th>
  </tr>
  <tr>
    <td width="50%">
      <img src="https://i.imgur.com/X9QgIgQ.png" alt="Nightfall" />
    </td>
    <td width="50%">
      <img src="https://i.imgur.com/Vk1LLmb.png" alt="Deeper Night" />
    </td>
  </tr>
  <tr>
    <th>Maron</th>
    <th>Winter</th>
  </tr>
  <tr>
    <td width="50%">
      <img src="https://i.imgur.com/BcEg3gJ.png" alt="Maron" />
    </td>
    <td width="50%">
      <img src="https://i.imgur.com/wGqgYG0.png" alt="Winter" />
    </td>
  </tr>
</table>

## Features

- Tree-sitter and LSP semantic highlighting.
- Integrations for popular plugins like Snacks, Telescope, blink.cmp and mini.nvim.
- Transparent backgrounds, dimmed inactive windows and configurable syntax styles.
- Per-flavor palette and highlight overrides.
- Compiled theme cache for faster subsequent loads.

## Installation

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
<summary>vim.pack (Neovim 0.12+)</summary>

```lua
vim.pack.add({
  "https://github.com/2giosangmitom/nightfall.nvim",
})

vim.cmd.colorscheme("nightfall")
```

</details>

Switch flavors anytime with `:colorscheme nightfall`, `:colorscheme deeper-night`, `:colorscheme maron` or `:colorscheme winter`.

## Configuration

Call `setup()` before loading the colorscheme if you want to change the defaults.

```lua
require("nightfall").setup({
  transparent = true,
  terminal_colors = true,
  dim_inactive = false,

  styles = {
    comments = { italic = false },
    functions = { bold = true },
  },
})
```

For the full list of defaults and options, see `:help nightfall-config`.

### Integrations

All integrations are enabled by default. See `:help NightfallOptions` for all available integrations.

```lua
require("nightfall").setup({
  integrations = {
    flash = { enabled = false },
    telescope = { style = "borderless" },
  },
})
```

<details>
<summary>Enable only selected integrations</summary>

```lua
require("nightfall").setup({
  default_integrations = false,
  integrations = {
    treesitter = { enabled = true, context = true },
    native_lsp = { enabled = true, semantic_tokens = true },
  },
})
```

</details>

### Overrides

Use `color_overrides` to change palette colors and `highlight_overrides` to customize individual highlight groups. Both accept `all` or a flavor name. Flavor-specific values take precedence.

```lua
require("nightfall").setup({
  color_overrides = {
    all = { fg = "#ffffff" },
    nightfall = { bg = "#0b0b14" },
  },
  highlight_overrides = {
    all = { Normal = { bg = "#120809" } },
    nightfall = function(colors)
      return { Comment = { fg = colors.teal, italic = false } }
    end,
  },
})
```

## lualine

Use the same flavor name as your colorscheme.

```lua
require("lualine").setup({
  options = { theme = "nightfall" },
})
```

## Extras

Matching themes for [Alacritty](extras/alacritty), [bottom](extras/bottom), [kitty](extras/kitty), [lazygit](extras/lazygit), [niri](extras/niri), [Noctalia](extras/noctalia) and [yazi](extras/yazi).

## Contributing

Issues and pull requests are welcome. Install [mise](https://mise.jdx.dev/), then run:

```sh
mise install
mise run ci
```

Use `mise tasks` to see all tasks, `mise run test-file tests/test_theme.lua` for a single test file, or `mise run generate` to update the help and extras.

Thanks to all contributors 💛

[![Contributors](https://contrib.rocks/image?repo=2giosangmitom/nightfall.nvim)](https://github.com/2giosangmitom/nightfall.nvim/graphs/contributors)
