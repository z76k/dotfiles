-- vim.o for single values, vim.opt for lists/paths.
-- Skipped because Neovim already does them: hidden, wildmenu, backspace,
-- syntax, filetype plugin indent, autoindent, incsearch, showmode, showcmd,
-- display=lastline, termguicolors, background=dark.
vim.g.mapleader = " "

-- General
vim.o.mouse = "a"                   -- Neovim default is "nvi"
vim.o.clipboard = "unnamed"         -- yy/p use the macOS clipboard
vim.opt.wildoptions:append("fuzzy") -- append keeps Neovim's default "pum"
vim.o.timeoutlen = 500
vim.opt.shortmess:append("I")       -- no intro screen

-- Syntax
vim.o.synmaxcol = 200

-- Indentation
vim.o.shiftwidth = 2
vim.o.tabstop = 2
vim.o.softtabstop = 2
vim.o.expandtab = true
vim.o.breakindent = true
vim.o.linebreak = true

-- Search
vim.o.ignorecase = true
vim.o.smartcase = true

-- Interface
vim.o.laststatus = 1 -- statusline only with 2+ windows (Neovim default is 2)
vim.o.cursorline = true
vim.o.scrolloff = 8
vim.o.splitright = true
vim.o.splitbelow = true
vim.o.list = true
vim.opt.listchars = { tab = "▸ ", extends = "❯", precedes = "❮", nbsp = "±" }

-- Backup, swap, undo, ShaDa.
-- Stored in Neovim's state dir (~/.local/state/nvim), not ~/.vim/files:
-- Vim and Neovim undo/swap/viminfo formats are incompatible, so sharing
-- those folders could corrupt files. It is also outside your dotfiles repo.
local state = vim.fn.stdpath("state")
for _, dir in ipairs({ "backup", "swap", "undo", "shada" }) do
  vim.fn.mkdir(state .. "/" .. dir, "p") -- must exist before use
end

vim.o.backup = true
vim.o.backupext = "-vimbackup"
vim.o.backupskip = ""                  -- back up every file
vim.opt.backupdir = { state .. "/backup//" }
vim.opt.directory = { state .. "/swap//" }
vim.o.updatecount = 100
vim.o.undofile = true
vim.opt.undodir = { state .. "/undo" }

-- viminfo became ShaDa. Neovim's default 'shada' already includes your
-- 'setting of 100 marks, so only the file location needs setting.
vim.o.shadafile = state .. "/shada/main.shada"
