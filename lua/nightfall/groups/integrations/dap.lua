--- https://github.com/mfussenegger/nvim-dap and
--- https://github.com/rcarriga/nvim-dap-ui

local utils = require("nightfall.utils")
local palette = require("nightfall.palette")

local M = {}

---@class NightfallDapOptions: NightfallIntegrationOptions, NightfallDapConfig

---@param c NightfallPalette
---@param o NightfallDapOptions
---@param flavor NightfallFlavor
---@return table<string,table>
function M.get(c, o, flavor)
  local vary_color = utils.vary_color(flavor)
  local accent = palette.accent(c, flavor)

  local result = {
    DapBreakpoint = { fg = c.red },
    DapBreakpointCondition = { fg = c.orange },
    DapBreakpointRejected = { fg = c.subtle },
    DapLogPoint = { fg = c.sky },
    DapStopped = { fg = c.gold },
    DapStoppedLine = { bg = utils.blend(c.gold, c.bg, 0.18) },
  }

  if o.ui then
    result = vim.tbl_extend("error", result, {
      DapUINormal = { link = "NormalFloat" },
      DapUIFloatNormal = { link = "NormalFloat" },
      DapUIFloatBorder = { link = "FloatBorder" },
      DapUIEndofBuffer = { fg = c.bg_dim },
      DapUIWinSelect = { fg = accent, bold = true },
      DapUIScope = { fg = c.cyan },
      DapUIType = { fg = vary_color(c.cyan, { nightfall = c.blue, winter = c.gold }) },
      DapUIVariable = { fg = c.fg },
      DapUIValue = { fg = c.silver },
      DapUIModifiedValue = { fg = c.gold, bold = true },
      DapUIDecoration = { fg = c.border },
      DapUIThread = { fg = c.green },
      DapUIStoppedThread = { fg = c.gold },
      DapUIFrameName = { fg = c.fg },
      DapUICurrentFrameName = { fg = accent, bold = true },
      DapUISource = { fg = c.lavender },
      DapUILineNumber = { fg = c.subtle },
      DapUIWatchesEmpty = { fg = c.subtle },
      DapUIWatchesValue = { fg = c.green },
      DapUIWatchesError = { fg = c.red },
      DapUIBreakpointsPath = { fg = c.sky },
      DapUIBreakpointsInfo = { fg = c.teal },
      DapUIBreakpointsCurrentLine = { fg = c.gold, bold = true },
      DapUIBreakpointsLine = { fg = c.subtle },
      DapUIBreakpointsDisabledLine = { fg = vary_color(c.border, { winter = c.subtle }) },
      DapUIStepOver = { fg = accent },
      DapUIStepInto = { fg = accent },
      DapUIStepBack = { fg = accent },
      DapUIStepOut = { fg = accent },
      DapUIStop = { fg = c.red },
      DapUIRestart = { fg = c.green },
      DapUIPlayPause = { fg = c.green },
      DapUIUnavailable = { fg = vary_color(c.border, { winter = c.subtle }) },
    })
  end

  return result
end

return M
