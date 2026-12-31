local builtin = require("telescope.builtin")

local plako_globs = {
	"!**/{vendor,node_modules,simpletest,googleapiclient,htmlpurifier,backups}/**",
	"!**/{braintree-php-*,stripe-php-*,orders-api-client-*,google-api-php-client-master,PHPExcel,Arabic-4.0,geoip2,mp3,epp/lib,inc/browser}/**",
	"!*-BACK-*",
	"!*.{png,gif,jpg,jpeg,bmp,ico,svg,webp,ttf,otf,woff,woff2,eot}",
	"!*.{pdf,z,gz,zip,phar,db,pyc,wrl,crt,pem,p12,lock,bak}",
}

local function project_dirs()
	local root, client = vim.fn.getcwd():match("^(/home/projectos/%d+/%d+%-([^/]+))")
	if not root then
		return nil
	end

	local dirs = vim.fn.glob("/opt/cms/v6/back/cli/*/*/" .. client, false, true)
	for _, dir in ipairs({ "face", "www/cli", "www/c", "www/j", "etc" }) do
		if vim.fn.isdirectory(root .. "/" .. dir) == 1 then
			table.insert(dirs, root .. "/" .. dir)
		end
	end
	return dirs
end

local function plako_dirs()
	local dirs = project_dirs() or {}
	for _, dir in ipairs({ "loc", "inc", "api", "cmp", "op", "workarea", "cgnrt", "plugin", "mbs", "face/desktop" }) do
		table.insert(dirs, "/opt/cms/v6/back/" .. dir)
	end
	table.insert(dirs, "/opt/cms/v6/front")
	return dirs
end

local function plako_path(_, path)
	return (path:gsub("^/opt/cms/v6/", "v6/"):gsub("^/home/projectos/%d+/[^/]+/", ""))
end

local function plako_grep(title, dirs)
	builtin.live_grep({
		prompt_title = title,
		search_dirs = dirs,
		glob_pattern = plako_globs,
		path_display = plako_path,
	})
end

vim.keymap.set("n", "<leader>pk", function()
	local command = { "rg", "--files", "--color", "never" }
	for _, glob in ipairs(plako_globs) do
		vim.list_extend(command, { "--glob", glob })
	end

	builtin.find_files({
		prompt_title = "Plako files",
		find_command = command,
		search_dirs = plako_dirs(),
		path_display = plako_path,
	})
end, { desc = "Fuzzy Plako files" })

vim.keymap.set("n", "<leader>pg", function()
	plako_grep("Project grep", project_dirs())
end, { desc = "Grep project and client code" })

vim.keymap.set("n", "<leader>pG", function()
	plako_grep("Plako grep", plako_dirs())
end, { desc = "Grep project and Plako framework" })
