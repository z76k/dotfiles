-- All mappings live here. Plugins are require()d inside the functions,
-- so a mapping only loads its plugin when pressed.
local map = vim.keymap.set

map("n", "<leader>e", function() require("yazi").yazi() end, { desc = "Explorer" })
map("n", "<leader>u", function() require("undotree").open() end, { desc = "Undo tree" })
map("n", "<leader>ff", function() require("fzf-lua").files() end, { desc = "Files" })
map("n", "<leader>fb", function() require("fzf-lua").buffers() end, { desc = "Buffers" })

-- Sneak-style: s forward, S backward, current window only
map({ "n", "x", "o" }, "s", function()
  require("flash").jump({ search = { forward = true, wrap = false } })
end, { desc = "Jump forward" })
map({ "n", "x", "o" }, "S", function()
  require("flash").jump({ search = { forward = false, wrap = false } })
end, { desc = "Jump backward" })
