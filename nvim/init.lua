require("config.options") -- first: sets the leader key before any mapping
require("config.keymaps")
require("plugins")        -- lua/plugins/init.lua

vim.pack.add({
  -- ...existing entries...
  "https://github.com/nvim-mini/mini.icons",
})

require("mini.icons").setup() -- add this line before the other requires
