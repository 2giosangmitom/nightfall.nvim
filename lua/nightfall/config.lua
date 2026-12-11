--- Configuration
---
--- Styles ~
---
--- Use `styles` to change syntax attributes such as `bold` and `italic`.
--- Set `italic = false` to turn off italics for a syntax category.
---
--- >lua
---   require("nightfall").setup({
---     styles = {
---       comments = { italic = false },
---       functions = { bold = true },
---     },
---   })
--- <
--- Overriding colors ~
---
--- Use `all` to change colors in every flavor. Overrides for a named flavor
--- take precedence. See |NightfallPalette| for available colors.
---
--- >lua
---   require("nightfall").setup({
---     color_overrides = {
---       all = { fg = "#ffffff" },
---       nightfall = { bg = "#0b0b14" },
---     },
---   })
--- <
--- Overriding highlights ~
---
--- Use the same flavor keys as `color_overrides`. Each entry can be a table
--- of highlights or a function receiving the palette. Unspecified attributes
--- keep their defaults.
--- Use |:Inspect| to find highlight groups under the cursor.
---
--- >lua
---   require("nightfall").setup({
---     highlight_overrides = {
---       all = { Normal = { bg = "#120809" } },
---       nightfall = function(colors)
---         return { Comment = { fg = colors.teal, italic = false } }
---       end,
---     },
---   })
--- <
--- Integrations ~
---
--- `auto_integrations` detects installed plugins through lazy.nvim, pckr.nvim
--- or vim.pack. Without plugin-manager information, all integrations are enabled.
--- Built-in LSP and Tree-sitter highlights remain enabled by default.
--- Explicit integration settings take precedence over detection.
--- Set `auto_integrations = false` to use the full list of default integrations.
--- Use `enabled = false` to disable an integration. With
--- `default_integrations = false`, explicitly enable the integrations and
--- optional features you want.
---@tag nightfall-config
---@toc_entry Options

local M = {}

---@tag NightfallStyles
---@class NightfallStyles
---@field comments? table
---@field keywords? table
---@field functions? table
---@field variables? table
---@field numbers? table
---@field exceptions? table
---@field conditionals? table
---@field constants? table
---@field operators? table
---@field coroutines? table
---@field strings? table
---@field types? table
---@field parameters? table
---@field booleans? table
---@field loops? table
---@field properties? table
---@field characters? table

---@class NightfallIntegrationConfig
---@field enabled? boolean
---@private

---@class NightfallDapConfig: NightfallIntegrationConfig
---@field ui? boolean
---@private

---@class NightfallPickerConfig: NightfallIntegrationConfig
---@field style? "bordered"|"borderless"
---@private

---@class NightfallMiniConfig: NightfallIntegrationConfig
---@field icons? boolean
---@field trailspace? boolean
---@field indentscope? boolean
---@private

---@class NightfallNativeLspConfig: NightfallIntegrationConfig
---@field semantic_tokens? boolean
---@private

---@class NightfallSnacksConfig: NightfallIntegrationConfig
---@field dashboard? boolean
---@field indent? boolean
---@field picker? boolean
---@private

---@class NightfallTreesitterConfig: NightfallIntegrationConfig
---@field context? boolean
---@private

---@class NightfallIntegrations: table<string, NightfallIntegrationConfig>
---@field aerial? NightfallIntegrationConfig
---@field alpha? NightfallIntegrationConfig
---@field blink? NightfallIntegrationConfig
---@field bufferline? NightfallIntegrationConfig
---@field dap? NightfallDapConfig
---@field diffview? NightfallIntegrationConfig
---@field fidget? NightfallIntegrationConfig
---@field flash? NightfallIntegrationConfig
---@field fzf? NightfallPickerConfig
---@field gitsigns? NightfallIntegrationConfig
---@field grug_far? NightfallIntegrationConfig
---@field illuminate? NightfallIntegrationConfig
---@field indent_blankline? NightfallIntegrationConfig
---@field lazy? NightfallIntegrationConfig
---@field leap? NightfallIntegrationConfig
---@field mason? NightfallIntegrationConfig
---@field mini? NightfallMiniConfig
---@field native_lsp? NightfallNativeLspConfig
---@field navic? NightfallIntegrationConfig
---@field neogit? NightfallIntegrationConfig
---@field neo_tree? NightfallIntegrationConfig
---@field neotest? NightfallIntegrationConfig
---@field noice? NightfallIntegrationConfig
---@field notify? NightfallIntegrationConfig
---@field nvim_cmp? NightfallIntegrationConfig
---@field nvim_tree? NightfallIntegrationConfig
---@field oil? NightfallIntegrationConfig
---@field rainbow_delimiters? NightfallIntegrationConfig
---@field render_markdown? NightfallIntegrationConfig
---@field snacks? NightfallSnacksConfig
---@field telescope? NightfallPickerConfig
---@field todo_comments? NightfallIntegrationConfig
---@field treesitter? NightfallTreesitterConfig
---@field trouble? NightfallIntegrationConfig
---@field which_key? NightfallIntegrationConfig
---@private

---@tag NightfallOptions
---@class NightfallOptions
---@field transparent? boolean Use transparent editor and window backgrounds.
---@field terminal_colors? boolean Apply the palette to `:terminal`.
---@field dim_inactive? boolean Dim unfocused windows.
---@field auto_integrations? boolean Automatically detect plugin integrations.
---@field default_integrations? boolean Enable default integrations.
---@field styles? NightfallStyles Syntax attributes such as bold and italic.
---@field integrations? NightfallIntegrations Per-plugin settings, keyed by integration name.
---@field color_overrides? table<string,table<string,string>> Palette colors to replace.
---@field highlight_overrides? table<string,table|fun(colors: NightfallPalette): table> Highlight groups to replace.

--- Default options.
---@eval return MiniDoc.afterlines_to_code(MiniDoc.current.eval_section)
---@type NightfallOptions
--minidoc_replace_start defaults = {
M.defaults = {
  --minidoc_replace_end
  transparent = false, -- Remove editor and window backgrounds.
  terminal_colors = true, -- Use the palette in :terminal.
  dim_inactive = false, -- Dim unfocused windows.
  auto_integrations = true, -- Detect plugins automatically.
  default_integrations = true, -- Enable default integrations.
  -- Syntax attributes (bold, italic, etc.).
  styles = {
    comments = { italic = true },
    keywords = { italic = true },
    functions = {},
    variables = {},
    numbers = {},
    exceptions = {},
    conditionals = {},
    constants = {},
    operators = {},
    coroutines = { italic = true },
    strings = {},
    types = {},
    parameters = {},
    booleans = {},
    loops = {},
    properties = {},
    characters = {},
  },
  integrations = {
    aerial = { enabled = true },
    alpha = { enabled = true },
    blink = { enabled = true },
    bufferline = { enabled = true },
    dap = { enabled = true, ui = true }, -- ui: nvim-dap-ui.
    diffview = { enabled = true },
    fidget = { enabled = true }, -- See :help nightfall-fidget.
    flash = { enabled = true },
    fzf = {
      enabled = true,
      style = "bordered", -- or "borderless"
    },
    gitsigns = { enabled = true },
    grug_far = { enabled = true },
    illuminate = { enabled = true },
    indent_blankline = { enabled = true },
    lazy = { enabled = true },
    leap = { enabled = true },
    mason = { enabled = true },
    mini = {
      enabled = true,
      icons = true, -- mini.icons
      trailspace = true, -- mini.trailspace
      indentscope = true, -- mini.indentscope
    },
    native_lsp = {
      enabled = true, -- Diagnostics and LSP references.
      semantic_tokens = true, -- LSP semantic highlighting.
    },
    navic = { enabled = true },
    neogit = { enabled = true },
    neo_tree = { enabled = true },
    neotest = { enabled = true },
    noice = { enabled = true },
    notify = { enabled = true },
    nvim_cmp = { enabled = true },
    nvim_tree = { enabled = true },
    oil = { enabled = true },
    rainbow_delimiters = { enabled = true },
    render_markdown = { enabled = true },
    snacks = {
      enabled = true, -- snacks.nvim (windows and notifier)
      dashboard = true,
      indent = true,
      picker = true,
    },
    telescope = {
      enabled = true,
      style = "bordered", -- or "borderless"
    },
    todo_comments = { enabled = true },
    treesitter = {
      enabled = true, -- Tree-sitter syntax highlighting.
      context = true, -- nvim-treesitter-context
    },
    trouble = { enabled = true },
    which_key = { enabled = true },
  },
  color_overrides = {}, -- Change palette colors.
  highlight_overrides = {}, -- Customize highlight groups.
}
--minidoc_afterlines_end

---@type NightfallOptions
---@private
local options = vim.deepcopy(M.defaults)

---@type NightfallIntegrations
---@private
local explicit_integrations = {}

---@param user NightfallOptions|nil
---@private
local function validate(user)
  vim.validate("opts", user, "table", true)
  if user == nil then return end

  for key, value in pairs(user) do
    if M.defaults[key] == nil then error(string.format("nightfall: unknown option `%s`", key), 0) end
    vim.validate(key, value, type(M.defaults[key]))
  end

  for name, integration in pairs(user.integrations or {}) do
    vim.validate("integrations." .. name, integration, "table")
  end

  for flavor, colors in pairs(user.color_overrides or {}) do
    vim.validate("color_overrides." .. flavor, colors, "table")
  end

  for flavor, groups in pairs(user.highlight_overrides or {}) do
    vim.validate("highlight_overrides." .. flavor, groups, { "table", "function" })
  end
end

--- Merge user options into a fresh copy of the defaults.
---@param user? NightfallOptions Options to apply. Anything omitted keeps its default.
---@usage >lua
---   require("nightfall").setup({
---     transparent = true,
---     integrations = { flash = { enabled = false } },
---   })
--- <
function M.setup(user)
  validate(user)
  user = user or {}

  local base = vim.deepcopy(M.defaults)
  if user.default_integrations == false then base.integrations = {} end

  options = vim.tbl_deep_extend("force", base, user)
  explicit_integrations = vim.deepcopy(user.integrations or {})
end

--- The options currently in effect.
---@return NightfallOptions
function M.get()
  if not options.auto_integrations or not options.default_integrations then return options end

  local detected = require("nightfall.integrations").detect()
  if not detected then return options end

  return vim.tbl_extend("force", options, {
    integrations = vim.tbl_deep_extend("force", options.integrations, detected, explicit_integrations),
  })
end

return M
