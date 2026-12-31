vim.pack.add({
	{ src = "https://github.com/nvim-tree/nvim-web-devicons" },
	{ src = "https://github.com/nvim-lualine/lualine.nvim" },
})

-- Follow the active Omarchy theme while keeping every section flat and
-- transparent: mode uses the mode accent, tabs use normal text, and the
-- branch/diff/diagnostics section uses the theme accent.
local function flat_auto_theme()
	local theme = require("lualine.utils.loader").load_theme("auto")
	local normal = theme.normal or {}
	local text = normal.c and normal.c.fg
	local accent = normal.b and normal.b.fg

	for name, mode in pairs(theme) do
		if type(mode) == "table" then
			if mode.a then
				if name ~= "inactive" then
					mode.a.fg = mode.a.bg
				end
				mode.a.bg = "None"
				mode.a.gui = "bold"
			end
			if name ~= "inactive" then
				if mode.b then
					mode.b.fg = text
					mode.b.bg = "None"
				end
				if mode.c then
					mode.c.fg = accent
					mode.c.bg = "None"
				end
			else
				if mode.b then
					mode.b.bg = "None"
				end
				if mode.c then
					mode.c.bg = "None"
				end
			end
		end
	end
	return theme
end

local lualine = require("lualine")

lualine.setup({
	options = {
		theme = flat_auto_theme,
		globalstatus = true,
		section_separators = "",
		component_separators = "",
	},
	sections = {
		lualine_a = {
			{
				"mode",
				fmt = function(str)
					local reg = vim.fn.reg_recording()
					if reg ~= "" then
						return str .. "  " .. reg
					end
					return str
				end,
				padding = { right = 1 },
			},
		},
		lualine_b = {
			{
				"tabs",
				mode = 1,
				fmt = function(name, context)
					if context.is_current or context.tabnr == vim.fn.tabpagenr() then
						if vim.bo.filetype ~= "oil" then
							return name
						end
						local dir = require("oil").get_current_dir()
						if dir then
							return vim.fn.fnamemodify(dir:gsub("/$", ""), ":t")
						end
					end

					return vim.fn.fnamemodify(vim.fn.getcwd(0, context.tabnr), ":t")
				end,
			},
		},
		lualine_c = { { "branch", icon = "", padding = { left = 2 } } },

		lualine_x = {
			{
				"diff",
				symbols = { added = " ", modified = "󰤌 ", removed = " " },
				padding = { left = 0, right = 2 },
			},
			{
				"diagnostics",
				symbols = { error = " ", warn = " ", info = " ", hint = " " },
				padding = { left = 0, right = 2 },
			},
		},
		lualine_y = { { "filetype", icon_only = true, padding = 0 } },
		lualine_z = {},
	},
})

-- lualine doesn't refresh on recording events by default.
vim.api.nvim_create_autocmd("RecordingEnter", {
	callback = function()
		lualine.refresh()
	end,
})
vim.api.nvim_create_autocmd("RecordingLeave", {
	callback = function()
		lualine.refresh()
	end,
})
