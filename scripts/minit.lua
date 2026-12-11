-- Headless entry point for the test and generation tasks.
-- Puts this plugin and its development dependencies on the runtimepath.

-- Keep plugin installations, lockfiles, and caches in Neovim's temporary directory.
local temp = vim.fn.tempname()
for _, dir in ipairs({ "config", "data", "state", "cache" }) do
  vim.env["XDG_" .. dir:upper() .. "_HOME"] = temp .. "/" .. dir
end
vim.o.packlockfile = vim.fn.stdpath("config") .. "/nvim-pack-lock.json"

vim.opt.rtp:prepend(".")
vim.opt.rtp:prepend("deps/mini.doc")
vim.opt.rtp:prepend("deps/mini.test")

require("mini.doc").setup()
require("mini.test").setup()
