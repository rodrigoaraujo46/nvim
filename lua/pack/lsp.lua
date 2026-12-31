vim.pack.add({
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/mason-org/mason-lspconfig.nvim",
	"https://github.com/neovim/nvim-lspconfig",
})

require("mason").setup()
require("mason-lspconfig").setup()

vim.lsp.config("html", {
	filetypes = { "html", "blade" },
	settings = {
		html = { format = { wrapLineLength = 0 } },
	},
})
vim.lsp.config("bashls", { filetypes = { "bash", "sh", "zsh" } })
vim.lsp.config("lua_ls", { settings = { Lua = { diagnostics = { globals = { "vim" } } } } })
