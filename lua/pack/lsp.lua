vim.pack.add({
	{ src = "https://github.com/mason-org/mason.nvim" },
	{ src = "https://github.com/mason-org/mason-lspconfig.nvim" },
	{ src = "https://github.com/neovim/nvim-lspconfig" },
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
