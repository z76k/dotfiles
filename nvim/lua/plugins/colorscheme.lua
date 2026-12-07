require("nord").setup({}) -- must run before :colorscheme
-- No Lua API exists for :colorscheme, so vim.cmd.colorscheme is needed.
vim.cmd.colorscheme("nord")
