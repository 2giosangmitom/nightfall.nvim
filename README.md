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

<details>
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
<summary>pckr.nvim</summary>

```lua
require("pckr").add({
  {
    "2giosangmitom/nightfall.nvim",
    config = function()
      require("nightfall").setup({})
      vim.cmd.colorscheme("nightfall")
    end,
  },
})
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

`auto_integrations` is enabled by default. It detects installed plugins through `lazy.nvim`, `pckr.nvim`, or Neovim's built-in `vim.pack`, and enables matching integrations even before those plugins are loaded. If no supported plugin manager provides plugin information, all integrations are enabled. Built-in LSP and Tree-sitter highlights remain enabled by default.

Explicit integration settings override auto-detection. Set `auto_integrations = false` to use all default integrations, or `default_integrations = false` to enable only selected integrations. See `:help NightfallOptions` for all available integrations.

```lua
require("nightfall").setup({ auto_integrations = false })
```

```lua
require("nightfall").setup({
  integrations = {
    flash = { enabled = false },
    telescope = { enabled = true, style = "borderless" },
    snacks = {
      picker = { style = "borderless" },
      dashboard = { enabled = false },
    },
    mini = {
      pick = { style = "borderless" },
      files = { style = "bordered" },
      tabline = { enabled = true },
    },
  },
})
```

Snacks and Mini highlights can be configured per module. Set a module to `{ enabled = false }` to disable its highlights. Picker styles support `"bordered"` and `"borderless"`; legacy boolean module settings and `snacks.style` are still accepted.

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

Nightfall also ships matching themes for other tools. See [extras/](extras/).

## Contributing

Issues and pull requests are welcome. Install [mise](https://mise.jdx.dev/), then run:

```sh
mise install
mise run ci
```

Use `mise tasks` to see all tasks, `mise run test-file tests/test_theme.lua` for a single test file, or `mise run generate` to update the help and extras.

Thanks to all contributors 💛

[![Contributors](https://contrib.rocks/image?repo=2giosangmitom/nightfall.nvim)](https://github.com/2giosangmitom/nightfall.nvim/graphs/contributors)
