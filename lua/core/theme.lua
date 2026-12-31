-- Load the active Omarchy theme without lazy.nvim.
-- Omarchy writes ~/.local/state/omarchy/current/theme/neovim.lua on every
-- theme set: a plain Lua table with the theme plugin and its colorscheme.
local M = {}

local spec_path = vim.fs.joinpath(vim.env.HOME, ".local", "state", "omarchy", "current", "theme", "neovim.lua")
local name_path = vim.fs.joinpath(vim.env.HOME, ".local", "state", "omarchy", "current", "theme.name")

local function parse_spec()
	local ok, spec = pcall(dofile, spec_path)
	if not ok or type(spec) ~= "table" then
		return nil
	end

	local plugin, colorscheme
	for _, entry in ipairs(spec) do
		if type(entry) == "table" and type(entry[1]) == "string" then
			if type(entry.opts) == "table" and type(entry.opts.colorscheme) == "string" then
				colorscheme = entry.opts.colorscheme
			elseif entry[1] ~= "LazyVim/LazyVim" then
				plugin = entry
			end
		end
	end
	if not plugin or not colorscheme then
		return nil
	end

	local repo = plugin[1]:gsub("^https://github%.com/", ""):gsub("%.git$", "")
	local src = repo:find("://") and repo or ("https://github.com/" .. repo)
	local tail = src:match("[^/]+$")
	return {
		src = src,
		name = plugin.name or tail,
		pack_name = plugin.name,
		branch = plugin.branch,
		version = plugin.version,
		opts = plugin.opts,
		colorscheme = colorscheme,
	}
end

local function apply_colorscheme(colorscheme)
	vim.o.background = "dark"
	vim.cmd("highlight clear")
	vim.cmd.colorscheme(colorscheme)
	require("core.transparency").apply()
	vim.api.nvim_exec_autocmds("ColorScheme", { modeline = false })
	vim.cmd("redraw!")
end

function M.apply()
	local theme = parse_spec()
	if not theme then
		if require("profiles").is_work() then
			vim.pack.add({
				{ src = "https://github.com/rose-pine/neovim", name = "rose-pine" },
			}, { confirm = false })
			apply_colorscheme("rose-pine-moon")
		end
		return
	end

	vim.pack.add({
		{
			src = theme.src,
			name = theme.pack_name,
			branch = theme.branch,
			version = theme.version,
		},
	}, { confirm = false })

	-- Themes like aether and catppuccin need setup(opts) for Omarchy's palette
	-- and options before the colorscheme is applied.
	if theme.opts then
		local ok, mod = pcall(require, theme.name)
		if ok and type(mod) == "table" and type(mod.setup) == "function" then
			mod.setup(theme.opts)
		end
	end

	apply_colorscheme(theme.colorscheme)
end

-- Watch for Omarchy theme changes (omarchy-theme-set updates theme.name and
-- regenerates neovim.lua, then runs theme-set hooks). This replaces lazy.nvim's
-- LazyReload autocmd for running Neovim instances.
local watcher, cooldown
local function start_watcher()
	if watcher or not vim.uv.fs_stat(name_path) then
		return
	end
	watcher = vim.uv.new_fs_event()
	if not watcher then
		return
	end
	vim.uv.fs_event_start(watcher, name_path, {}, function()
		if cooldown and cooldown:is_active() then
			return
		end
		cooldown = vim.defer_fn(vim.schedule_wrap(function()
			M.apply()
		end), 100)
	end)
end

M.apply()
start_watcher()

return M
