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
			append_args = {
				'--rules={"@PSR12":true,"braces_position":{"functions_opening_brace":"same_line","classes_opening_brace":"same_line","anonymous_functions_opening_brace":"same_line"}}',
				"--allow-unsupported-php-version=yes",
			},
		},
		["biome-check"] = { require_cwd = true },
	},
	formatters_by_ft = {
		php = { "php_cs_fixer", lsp_format = "fallback" },
		go = { "gofumpt" },
		lua = { "stylua" },
		["_"] = { lsp_format = "fallback" },
	},
	format_on_save = true,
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
	"html",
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
