-- Jumping (replaces vim-sneak). Flash respects ignorecase/smartcase.
require("flash").setup({
  modes = { char = { enabled = false } }, -- keep f/F/t/T vanilla
  search = { multi_window = false },      -- Sneak only searched this window
})

-- Explorer (replaces :Explore). Disable netrw so yazi opens for directories.
-- Must be set before Neovim sources plugins, which happens after init.lua.
vim.g.loaded_netrwPlugin = 1
vim.api.nvim_create_autocmd("UIEnter", {
  callback = function()
    -- Newer Neovim builds ship a directory browser; no-op if absent.
    pcall(vim.api.nvim_del_augroup_by_name, "nvim.dir")
    require("yazi").setup({ open_for_directories = true })
  end,
})

-- Undo tree (replaces mbbill/undotree): built into Neovim 0.12, off by
-- default. packadd has no Lua API, hence vim.cmd.
vim.cmd.packadd("nvim.undotree")
