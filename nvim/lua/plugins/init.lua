-- One vim.pack.add call. Neovim asks to confirm on the first launch.
-- Update with :lua vim.pack.update(). Commit nvim-pack-lock.json.
vim.pack.add({
  { src = "https://github.com/catppuccin/nvim", name = "catppuccin" },
  "https://github.com/gbprod/nord.nvim",
  "https://github.com/ibhagwan/fzf-lua",
  "https://github.com/folke/which-key.nvim",
  "https://github.com/folke/flash.nvim",
  "https://github.com/mikavilpas/yazi.nvim",
  "https://github.com/nvim-lua/plenary.nvim", -- required by yazi.nvim
})

require("plugins.colorscheme")
require("plugins.navigation")
require("plugins.which-key")
