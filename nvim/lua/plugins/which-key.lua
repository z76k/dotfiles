local wk = require("which-key")
wk.setup({})
-- Single keys get labels from `desc` in keymaps.lua. Only groups go here.
wk.add({
  { "<leader>f", group = "Find" },
})
