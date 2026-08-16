vim.pack.add({
	{ src = "https://github.com/mason-org/mason.nvim" },
	{ src = "https://github.com/mason-org/mason-lspconfig.nvim" },
	{ src = "https://github.com/neovim/nvim-lspconfig" },
})

require("mason").setup()
require("mason-lspconfig").setup()

vim.lsp.config("bashls", { filetypes = { "bash", "sh", "zsh" } })
vim.lsp.config("laravel_lsp", {
	cmd = { "laravel-lsp" },
	filetypes = { "php", "blade" },
	root_dir = function(bufnr, on_dir)
		local root = vim.fs.root(bufnr, "artisan")

		if root then
			on_dir(root)
		end
	end,
})

vim.lsp.enable("sourcekit")
vim.lsp.enable("laravel_lsp")
