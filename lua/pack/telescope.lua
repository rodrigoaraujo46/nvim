vim.pack.add({
	"https://github.com/nvim-lua/plenary.nvim",
	"https://github.com/nvim-tree/nvim-web-devicons",
	"https://github.com/nvim-telescope/telescope-fzy-native.nvim",
	{ src = "https://github.com/nvim-telescope/telescope.nvim", version = vim.version.range("0.2.*") },
})

local builtin = require("telescope.builtin")

require('telescope').load_extension('fzy_native')

vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Fuzzy files" })

vim.keymap.set("n", "<leader>f.", function()
	builtin.find_files({ hidden = true, no_ignore = true })
end, { desc = "Fuzzy hidden files" })

vim.keymap.set("n", "<leader>fg", builtin.git_files, { desc = "Fuzzy git files" })

vim.keymap.set("n", "<leader>pws", function()
	local word = vim.fn.expand("<cword>")
	builtin.grep_string({ search = word })
end, { desc = "Grep current word" })

vim.keymap.set("n", "<leader>pWs", function()
	local word = vim.fn.expand("<cWORD>")
	builtin.grep_string({ search = word })
end, { desc = "Grep current WORD" })

vim.keymap.set("n", "<leader>fw", builtin.live_grep, { desc = "Live grep" })
vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Telescope help" })
