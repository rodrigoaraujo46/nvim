vim.pack.add({ { src = "http://github.com/stevearc/conform.nvim" } })

local conform = require("conform")

local options = {
	formatters = {
		gofumpt = {
			append_args = { "-extra" },
			env = {
				GOFUMPT_SPLIT_LONG_LINES = "on",
			},
		},
		php_cs_fixer = {
			append_args = { "--config=" .. vim.fn.stdpath("config") .. "/php-cs-fixer.php" },
		},
		["biome-check"] = { require_cwd = true },
	},
	formatters_by_ft = {
		php = { "php_cs_fixer", lsp_format = "fallback" },
		go = { "gofumpt" },
		lua = { "stylua" },
		["_"] = { lsp_format = "fallback" },
	},
	default_format_opts = { timeout_ms = 5000 },
	format_on_save = false,
}

---@param filetypes string[]
---@param formatters table
local function share_formatters(filetypes, formatters)
	for _, type in ipairs(filetypes) do
		options.formatters_by_ft[type] = formatters
	end
end

share_formatters({
	"astro",
	"css",
	"graphql",
	"javascript",
	"javascriptreact",
	"json",
	"jsonc",
	"svelte",
	"typescript",
	"typescriptreact",
	"vue",
}, { "biome-check", "biome", stop_after_first = true })

conform.setup(options)

vim.keymap.set({ "n", "v" }, "<leader>f", function()
	conform.format()
end, { desc = "Format" })
