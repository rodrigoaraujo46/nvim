vim.pack.add({ "https://github.com/stevearc/conform.nvim" })

local conform = require("conform")

conform.setup({ formatters_by_ft = { lua = { "stylua" } } })
vim.keymap.set("n", "<leader>f", function()
	conform.format()
end, { desc = "Format buffer" })
