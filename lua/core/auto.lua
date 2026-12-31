vim.api.nvim_create_autocmd("TextYankPost", {
	pattern = "*",
	callback = function()
		vim.highlight.on_yank({
			higroup = "IncSearch",
			timeout = 40,
		})
	end,
})

vim.api.nvim_create_autocmd("BufWritePre", {
	group = vim.api.nvim_create_augroup("animus_formatting", {}),
	pattern = "*",
	command = [[%s/\s\+$//e]],
	desc = "Remove spaces at the end",
})
