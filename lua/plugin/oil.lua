vim.pack.add({
	"https://github.com/nvim-mini/mini.icons",
	"https://github.com/nvim-tree/nvim-web-devicons",
	"https://github.com/stevearc/oil.nvim",
})

local oil = require("oil")

-- Work deletes permanently; personal uses the system trash.
oil.setup({
	delete_to_trash = not require("profiles").is_work(),
	skip_confirm_for_simple_edits = true,
})

require("mini.icons").setup()
vim.keymap.set("n", "-", oil.open, { desc = "Open file explorer" })
