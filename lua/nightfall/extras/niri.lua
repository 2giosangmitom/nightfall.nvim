local palette = require("nightfall.palette")

---@param c NightfallPalette
---@param flavor NightfallFlavor
---@return string[]
return function(c, flavor)
  local accent = palette.accent(c, flavor)
  local lines = {
    "layout {",
    string.format('    background-color "%s"', c.bg),
  }

  for _, section in ipairs({ "focus-ring", "border", "tab-indicator" }) do
    vim.list_extend(lines, {
      "",
      "    " .. section .. " {",
      string.format('        active-color "%s"', accent),
      string.format('        inactive-color "%s"', flavor == "winter" and c.subtle or c.border),
      string.format('        urgent-color "%s"', c.red),
      "    }",
    })
  end

  vim.list_extend(lines, {
    "",
    "    insert-hint {",
    string.format('        color "%s80"', accent),
    "    }",
    "}",
    "",
    "overview {",
    string.format('    backdrop-color "%s"', c.bg_dim),
    "}",
  })

  return lines
end
