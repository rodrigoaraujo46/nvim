vim.pack.add({
	"https://github.com/nvim-tree/nvim-web-devicons",
	"https://github.com/nvim-lua/plenary.nvim",
	"https://github.com/nvim-telescope/telescope-fzy-native.nvim",
	"https://github.com/nvim-telescope/telescope.nvim",
})

local builtin = require("telescope.builtin")
require("telescope").load_extension("fzy_native")

vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Telescope find files" })
vim.keymap.set("n", "<leader>fw", builtin.live_grep, { desc = "Telescope live grep" })
vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Telescope buffers" })
vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Telescope help tags" })
vim.keymap.set("n", "<leader>fg", function()
	local ok = pcall(builtin.git_files)
	if not ok then
		builtin.find_files()
	end
end, { desc = "Find files" })
