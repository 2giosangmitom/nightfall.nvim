--- Yazi 26.x theme. Unknown tables cause errors, and unknown keys are ignored.

local utils = require("nightfall.utils")
local toml = require("nightfall.extras.toml")
local palette = require("nightfall.palette")

--- First match wins. Match MIME globs with `**/` to include files on disk.
---@param rules table[]
---@return string[]
---@private
local function filetype(rules)
  local lines = { "[filetype]", "rules = [" }

  for _, rule in ipairs(rules) do
    lines[#lines + 1] = "  " .. toml.render(rule) .. ","
  end

  lines[#lines + 1] = "]"
  lines[#lines + 1] = ""
  return lines
end

---@param c NightfallPalette
---@param flavor NightfallFlavor
---@return string[]
return function(c, flavor)
  local vary_color = utils.vary_color(flavor)
  local accent = palette.accent(c, flavor)
  local on_accent = palette.on_accent(c, flavor)
  local border = vary_color(c.border, { winter = c.subtle })

  local lines = toml.sections({
    {
      "mgr",
      {
        { "cwd", { fg = c.cyan } },
        { "find_keyword", { fg = c.gold, bold = true } },
        { "find_position", { fg = c.magenta, bg = "reset", bold = true } },
        { "symlink_target", { fg = c.gray, italic = true } },
        { "marker_copied", { fg = c.green, bg = c.green } },
        { "marker_cut", { fg = c.red, bg = c.red } },
        { "marker_marked", { fg = c.teal, bg = c.teal } },
        { "marker_selected", { fg = c.gold, bg = c.gold } },
        { "count_copied", { fg = on_accent, bg = c.green } },
        { "count_cut", { fg = on_accent, bg = c.red } },
        { "count_selected", { fg = on_accent, bg = c.gold } },
        { "border_symbol", "│" },
        { "border_style", { fg = border } },
      },
    },
    {
      "tabs",
      {
        { "active", { fg = on_accent, bg = accent, bold = true } },
        { "inactive", { fg = c.fg, bg = c.overlay } },
      },
    },
    {
      "mode",
      {
        { "normal_main", { fg = on_accent, bg = accent, bold = true } },
        { "normal_alt", { fg = accent, bg = c.overlay } },
        { "select_main", { fg = on_accent, bg = c.green, bold = true } },
        { "select_alt", { fg = c.green, bg = c.overlay } },
        { "unset_main", { fg = on_accent, bg = c.rose, bold = true } },
        { "unset_alt", { fg = c.rose, bg = c.overlay } },
      },
    },
    {
      -- Hovered file in each pane.
      "indicator",
      {
        { "parent", { fg = c.fg, bg = c.overlay } },
        { "current", { fg = c.fg, bg = c.overlay } },
        { "preview", { underline = true } },
      },
    },
    {
      "status",
      {
        { "overall", { fg = c.fg, bg = c.bg } },
        { "sep_left", { open = "", close = "" } },
        { "sep_right", { open = "", close = "" } },
        { "perm_sep", { fg = c.subtle } },
        { "perm_type", { fg = c.blue } },
        { "perm_read", { fg = c.gold } },
        { "perm_write", { fg = c.red } },
        { "perm_exec", { fg = c.green } },
        { "progress_label", { fg = c.white, bold = true } },
        { "progress_normal", { fg = accent, bg = c.overlay } },
        { "progress_error", { fg = c.red, bg = c.overlay } },
      },
    },
    {
      "which",
      {
        { "border", { fg = accent } },
        { "cols", 3 },
        { "mask", { bg = c.overlay } },
        { "cand", { fg = c.cyan } },
        { "rest", { fg = c.gray } },
        { "desc", { fg = c.magenta } },
        { "separator", "  " },
        { "separator_style", { fg = c.border } },
      },
    },
    {
      "confirm",
      {
        { "border", { fg = accent } },
        { "title", { fg = accent } },
        { "body", { fg = c.fg } },
        { "list", { fg = c.cyan } },
        { "btn_yes", { fg = on_accent, bg = c.green } },
        { "btn_no", { fg = on_accent, bg = c.red } },
      },
    },
    {
      -- File metadata.
      "spot",
      {
        { "border", { fg = accent } },
        { "title", { fg = accent } },
        { "tbl_col", { fg = c.cyan } },
        { "tbl_cell", { fg = on_accent, bg = c.gold } },
      },
    },
    {
      "notify",
      {
        { "title_info", { fg = c.green } },
        { "title_warn", { fg = c.yellow } },
        { "title_error", { fg = c.red } },
      },
    },
    {
      "pick",
      {
        { "border", { fg = accent } },
        { "active", { fg = c.magenta, bold = true } },
        { "inactive", { fg = c.fg } },
      },
    },
    {
      "input",
      {
        { "border", { fg = accent } },
        { "title", { fg = c.fg } },
        { "value", { fg = c.fg } },
        { "selected", { bg = c.overlay } },
      },
    },
    {
      "cmp",
      {
        { "border", { fg = accent } },
        { "active", { fg = c.magenta, bold = true } },
        { "inactive", { fg = c.fg } },
      },
    },
    {
      "tasks",
      {
        { "border", { fg = accent } },
        { "title", { fg = c.fg } },
        { "hovered", { fg = c.magenta, underline = true } },
      },
    },
    {
      "help",
      {
        { "border", { fg = accent } },
        { "chord", { fg = c.cyan } },
        { "action", { fg = c.magenta } },
        { "hovered", { bg = c.overlay, bold = true } },
      },
    },
  })

  vim.list_extend(
    lines,
    filetype({
      -- Image.
      { mime = "**/image/*", fg = c.cyan },
      -- Media.
      { mime = "**/{audio,video}/*", fg = c.gold },
      -- Archive.
      {
        mime = "**/application/{zip,rar,7z*,tar,gzip,xz,zstd,bzip*,lzma,compress,archive,cpio,arj,xar,ms-cab*}",
        fg = c.magenta,
      },
      -- Document.
      { mime = "**/application/{pdf,doc,rtf}", fg = c.green },
      -- Missing or stale virtual files.
      { mime = "vfs/{absent,stale}", fg = c.gray },
      -- Broken symlinks and inaccessible files.
      { url = "*", is = "orphan", bg = c.red },
      { url = "*", is = "dummy", bg = c.red },
      { url = "*/", is = "dummy", bg = c.red },
      -- Executable and directory fallbacks.
      { url = "*", is = "exec", fg = c.green },
      { url = "*/", fg = accent },
    })
  )

  return lines
end
