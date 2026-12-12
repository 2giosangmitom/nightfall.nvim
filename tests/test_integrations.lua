local expect = MiniTest.expect
local config = require("nightfall.config")
local theme = require("nightfall.theme")
local T = MiniTest.new_set({ hooks = { post_case = function() config.setup() end } })

T["feature switches"] = MiniTest.new_set({
  parametrize = {
    { "snacks", "dashboard", "SnacksDashboardNormal", "SnacksNormal" },
    { "snacks", "indent", "SnacksIndent", "SnacksNormal" },
    { "snacks", "picker", "SnacksPicker", "SnacksNormal" },
    { "mini", "icons", "MiniIconsBlue", "MiniFilesNormal" },
    { "mini", "trailspace", "MiniTrailspace", "MiniFilesNormal" },
    { "mini", "indentscope", "MiniIndentscopeSymbol", "MiniFilesNormal" },
    { "native_lsp", "semantic_tokens", "@lsp.type.variable", "DiagnosticError" },
    { "treesitter", "context", "TreesitterContext", "@variable" },
  },
})

T["feature switches"]["only remove their own groups"] = function(name, feature, group, shared)
  for _, flavor in ipairs(require("nightfall").flavors) do
    config.setup()
    local enabled = theme.build(flavor, config.get()).highlights
    config.setup({ integrations = { [name] = { [feature] = false } } })
    local disabled = theme.build(flavor, config.get()).highlights
    expect.equality(enabled[group] ~= nil, true)
    expect.equality(disabled[group], nil)
    expect.equality(disabled[shared], enabled[shared])
    for key, spec in pairs(disabled) do
      expect.equality(spec, enabled[key], { fail_reason = flavor .. "." .. key })
    end
  end
end

T["nested modules"] = function()
  local names = { "mini", "snacks" }
  for _, flavor in ipairs(require("nightfall").flavors) do
    config.setup({ auto_integrations = false })
    local all = theme.build(flavor, config.get()).highlights
    for _, name in ipairs(names) do
      for module, settings in pairs(config.defaults.integrations[name]) do
        if type(settings) == "table" then
          local opts = { default_integrations = false, integrations = { [name] = { [module] = {} } } }
          local before = vim.deepcopy(opts)
          config.setup(opts)
          local only = theme.build(flavor, config.get()).highlights
          expect.equality(opts, before)
          config.setup({ auto_integrations = false, integrations = { [name] = { [module] = { enabled = false } } } })
          local disabled = theme.build(flavor, config.get()).highlights
          local count = 0
          for group, spec in pairs(all) do
            if disabled[group] == nil then
              expect.equality(only[group], spec, { fail_reason = group })
              count = count + 1
            elseif vim.startswith(group, name == "mini" and "Mini" or "Snacks") then
              expect.equality(only[group], nil, { fail_reason = group })
            end
          end
          expect.equality(count > 0, true, { fail_reason = name .. "." .. module })
        end
      end
    end
  end
end

T["nested picker styles and tabline"] = function()
  local palette = require("nightfall.palette")
  for _, flavor in ipairs(palette.flavors) do
    local c = palette.get(flavor)
    for _, transparent in ipairs({ false, true }) do
      config.setup({
        auto_integrations = false,
        transparent = transparent,
        integrations = {
          snacks = { style = "bordered", picker = { style = "borderless" }, notifier = { enabled = false } },
          mini = { pick = { style = "borderless" }, files = { style = "borderless" }, tabline = {} },
        },
      })
      local h = theme.build(flavor, config.get()).highlights
      local bg = transparent and "NONE" or c.bg_dim
      local border = { fg = bg, bg = bg }
      for _, group in ipairs({ "SnacksPickerBorder", "MiniPickBorder", "MiniFilesBorder" }) do
        expect.equality(h[group], border)
      end
      expect.equality(h.SnacksNotifierHistory, nil)
      expect.equality(h.SnacksNotifierInfo, nil)
      expect.equality(h.MiniPickBorderText.bg, palette.accent(c, flavor))
      for _, group in ipairs({
        "Current",
        "Visible",
        "Hidden",
        "ModifiedCurrent",
        "ModifiedVisible",
        "ModifiedHidden",
        "Fill",
        "Tabpagesection",
        "Trunc",
      }) do
        expect.equality(h["MiniTabline" .. group] ~= nil, true)
      end
      expect.equality(h.MiniTablineTrunc.link, "MiniTablineHidden")
      expect.equality(h.MiniTablineCurrent.bg, transparent and "NONE" or c.bg)
      expect.equality(h.MiniTablineHidden.fg, c.gray)
    end
  end
end

T["scoped settings"] = function()
  for _, flavor in ipairs(require("nightfall").flavors) do
    local colors = require("nightfall.palette").get(flavor)
    for name, defaults in pairs(config.defaults.integrations) do
      local settings = vim.tbl_extend("force", vim.deepcopy(defaults), {
        transparent = true,
        styles = vim.deepcopy(config.defaults.styles),
      })
      local before = vim.deepcopy(settings)
      local groups = require("nightfall.groups.integrations." .. name).get(colors, settings, flavor)
      expect.equality(vim.tbl_count(groups) > 0, true, { fail_reason = name })
      expect.equality(settings, before, { fail_reason = name .. " mutated its settings" })
    end
  end
end

T["completion and symbol kinds"] = function()
  for _, flavor in ipairs(require("nightfall").flavors) do
    local highlights = theme.build(flavor, config.defaults).highlights
    for _, kind in ipairs(vim.lsp.protocol.CompletionItemKind) do
      local cmp = "CmpItemKind" .. kind
      expect.equality(highlights[cmp].fg, highlights["BlinkCmpKind" .. kind].fg)
      expect.equality(highlights[cmp .. "Icon"].link, cmp)
    end
    for _, kind in ipairs(vim.lsp.protocol.SymbolKind) do
      expect.equality(highlights["Aerial" .. kind].fg, highlights["NavicIcons" .. kind].fg)
      expect.equality(highlights["Aerial" .. kind .. "Icon"].link, "Aerial" .. kind)
    end
    expect.equality(highlights.CmpSel.link, "PmenuSel")
    expect.equality(highlights.BlinkCmpMenuSelection.link, "PmenuSel")
    local colors = require("nightfall.palette").get(flavor)
    expect.equality(highlights.BlinkCmpLabelMatch.fg, colors.sky)
    expect.equality(highlights.BlinkCmpLabel.fg, colors.silver)
    expect.equality(highlights.BlinkCmpLabelDeprecated.fg, colors.gray)
    for _, name in ipairs({ "MenuBorder", "DocBorder", "DocSeparator", "SignatureHelpBorder" }) do
      expect.equality(highlights["BlinkCmp" .. name].fg, colors.border)
    end
  end
end

T["completion integrations work independently"] = function()
  for _, name in ipairs({ "blink", "nvim_cmp" }) do
    config.setup({ default_integrations = false, integrations = { [name] = { enabled = true } } })
    local highlights = theme.build("winter", config.get()).highlights
    local group = name == "blink" and "BlinkCmpMenuSelection" or "CmpSel"
    expect.equality(highlights[group].link, "PmenuSel")
    expect.equality(highlights[name == "blink" and "CmpSel" or "BlinkCmpMenuSelection"], nil)
  end
end

T["picker styles are consistent"] = function()
  local palette = require("nightfall.palette")
  for _, flavor in ipairs(palette.flavors) do
    local c = palette.get(flavor)
    local accent = palette.accent(c, flavor)
    local on_accent = palette.on_accent(c, flavor)
    for _, transparent in ipairs({ false, true }) do
      for _, style in ipairs({ "bordered", "borderless" }) do
        config.setup({
          transparent = transparent,
          integrations = { telescope = { style = style }, fzf = { style = style }, snacks = { style = style } },
        })
        local h = theme.build(flavor, config.get()).highlights
        local borderless = style == "borderless"
        local bg = transparent and "NONE" or c.bg_dim
        local prompt_bg = transparent and "NONE" or c.surface
        local border = borderless and { fg = bg, bg = bg } or { link = "FloatBorder" }
        local prompt_border = borderless and { fg = prompt_bg, bg = prompt_bg } or border
        for _, name in ipairs({ "TelescopeBorder", "FzfLuaBorder", "FzfLuaPreviewBorder", "SnacksPickerBorder" }) do
          expect.equality(h[name], border)
        end
        expect.equality(h.TelescopePromptBorder, prompt_border)
        expect.equality(h.SnacksPickerInputBorder, prompt_border)
        for _, name in ipairs({ "TelescopePromptTitle", "FzfLuaTitle", "SnacksPickerTitle" }) do
          expect.equality(
            h[name],
            borderless and { fg = on_accent, bg = accent, bold = true } or { fg = accent, bold = true }
          )
        end
        for _, name in ipairs({ "TelescopePreviewTitle", "FzfLuaPreviewTitle", "SnacksPickerPreviewTitle" }) do
          expect.equality(
            h[name],
            borderless and { fg = on_accent, bg = c.green, bold = true } or { fg = c.green, bold = true }
          )
        end
        expect.equality(h.SnacksPickerListTitle, h.TelescopeResultsTitle)
        expect.equality(h.SnacksPickerInput, h.TelescopePromptNormal)
        expect.equality(h.SnacksPickerPreviewBorder, { link = "SnacksPickerBorder" })
        expect.equality(h.SnacksPickerListBorder, { link = "SnacksPickerBorder" })
      end
    end
  end
end

T["rejects unknown Snacks picker style"] = function()
  ---@diagnostic disable-next-line: assign-type-mismatch
  config.setup({ integrations = { snacks = { style = "invalid" } } })
  expect.error(function() theme.build("nightfall", config.get()) end, "unknown snacks style")
end

T["uses current integration groups"] = function()
  local highlights = theme.build("nightfall", config.defaults).highlights
  for _, group in ipairs({
    "GrugFarResultsLineNr",
    "GrugFarResultsColumnNr",
    "OilOrphanLinkTargetHidden",
    "TroubleIconFile",
    "TroubleIndentFoldOpen",
    "NeogitChangeUnmerged",
    "NvimTreeGitFileDirtyHL",
    "NvimTreeDiagnosticErrorFolderHL",
    "SnacksPickerListCursorLine",
    "SnacksFooterKey",
    "LeapLabel",
    "LazyReasonRequire",
    "FzfLuaFzfQuery",
    "RenderMarkdownQuote1",
  }) do
    expect.equality(highlights[group] ~= nil, true, { fail_reason = group })
  end
  for _, group in ipairs({
    "GrugFarResultsLineNo",
    "GrugFarResultsLineColumn",
    "TroubleIconFilename",
    "TroubleFoldIcon",
    "NeogitChangeBothModified",
    "NvimTreeGitDirty",
    "SnacksPickerCursorLine",
    "SnacksScratchDesc",
    "LeapBackdrop",
    "LeapLabelPrimary",
    "LeapLabelSecondary",
    "LazyTaskError",
    "LspInfoBorder",
  }) do
    expect.equality(highlights[group], nil, { fail_reason = group })
  end
  for _, kind in ipairs({ "Add", "Change", "Delete", "Changedelete", "Topdelete", "Untracked" }) do
    for _, suffix in ipairs({ "", "Nr", "Cul" }) do
      expect.equality(highlights["GitSigns" .. kind .. suffix] ~= nil, true)
      expect.equality(highlights["GitSignsStaged" .. kind .. suffix] ~= nil, true)
    end
  end
end

return T
