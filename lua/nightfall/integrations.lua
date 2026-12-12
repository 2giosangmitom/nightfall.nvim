local M = {}

local plugins = {
  aerial = "aerial.nvim",
  alpha = "alpha-nvim",
  blink = "blink.cmp",
  bufferline = "bufferline.nvim",
  diffview = "diffview.nvim",
  fidget = "fidget.nvim",
  flash = "flash.nvim",
  fzf = "fzf-lua",
  gitsigns = "gitsigns.nvim",
  grug_far = "grug-far.nvim",
  illuminate = "vim-illuminate",
  indent_blankline = "indent-blankline.nvim",
  lazy = "lazy.nvim",
  leap = "leap.nvim",
  mason = "mason.nvim",
  navic = "nvim-navic",
  neogit = "neogit",
  neo_tree = "neo-tree.nvim",
  neotest = "neotest",
  noice = "noice.nvim",
  notify = "nvim-notify",
  nvim_cmp = "nvim-cmp",
  nvim_tree = "nvim-tree.lua",
  oil = "oil.nvim",
  rainbow_delimiters = "rainbow-delimiters.nvim",
  render_markdown = "render-markdown.nvim",
  snacks = "snacks.nvim",
  telescope = "telescope.nvim",
  todo_comments = "todo-comments.nvim",
  trouble = "trouble.nvim",
  which_key = "which-key.nvim",
}

---@return table<string, boolean>|nil
local function installed_plugins()
  ---@type table<string, boolean>
  local names = {}
  local detected = false

  local function add(name, url)
    names[name] = true
    if url then
      local repo = url:gsub("/+$", ""):match("[^/]+$")
      if repo then names[repo:gsub("%.git$", "")] = true end
    end
  end

  local function registry(manager, module, field)
    if not package.loaded[manager] then return end
    local ok, data = pcall(require, module)
    if not ok or type(data[field]) ~= "table" then return end
    detected = true
    for name, plugin in pairs(data[field]) do
      add(name, plugin.url)
    end
  end

  registry("lazy", "lazy.core.config", "plugins")
  registry("pckr", "pckr.plugin", "plugins_by_name")

  if vim.fn.has("nvim-0.12") == 1 then
    local ok, installed = pcall(vim.pack.get, nil, { info = false })
    if ok and #installed > 0 then
      detected = true
      for _, plugin in ipairs(installed) do
        add(plugin.spec.name, plugin.spec.src)
      end
    end
  end

  return detected and names or nil
end

--- Resolve integration defaults using the configured plugin managers.
---@return NightfallIntegrations|nil
function M.detect()
  local names = installed_plugins()
  if not names then return nil end

  local result = {}
  for integration, plugin in pairs(plugins) do
    result[integration] = { enabled = names[plugin] == true }
  end

  local mini = names["mini.nvim"] == true
  local has_mini = mini
  for name in pairs(names) do
    if vim.startswith(name, "mini.") then
      has_mini = true
      break
    end
  end
  result.mini = { enabled = has_mini }
  for module in pairs(require("nightfall.config").defaults.integrations.mini) do
    if module ~= "enabled" then result.mini[module] = { enabled = mini or names["mini." .. module] == true } end
  end
  result.dap = {
    enabled = names["nvim-dap"] == true or names["nvim-dap-ui"] == true,
    ui = names["nvim-dap-ui"] == true,
  }
  -- These are Neovim features, even without the corresponding external plugins.
  result.native_lsp = { enabled = true }
  result.treesitter = { enabled = true, context = names["nvim-treesitter-context"] == true }

  return result
end

return M
