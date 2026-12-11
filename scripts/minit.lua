-- Headless entry point for the test and generation tasks.
-- Puts this plugin and its development dependencies on the runtimepath.

vim.opt.rtp:prepend(".")
vim.opt.rtp:prepend("deps/mini.doc")
vim.opt.rtp:prepend("deps/mini.test")

require("mini.doc").setup()
require("mini.test").setup()
