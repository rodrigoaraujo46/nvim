local M = {}

-- Hostnames that use the work profile. Add your work machine(s) here.
local work_hosts = {"pc-rodrigo"}

local hostname = vim.uv.os_gethostname()
M.name = vim.tbl_contains(work_hosts, hostname) and "work" or "personal"

function M.is_work()
	return M.name == "work"
end

-- Load lua/profiles/<name>/init.lua after core and plugins, so work/personal
-- config can add plugins, keymaps, or override settings.
function M.load()
	local ok, err = pcall(require, "profiles." .. M.name)
	if not ok and not err:find("not found", 1, true) then
		vim.notify("Failed to load " .. M.name .. " profile: " .. err, vim.log.levels.ERROR)
	end
end

return M
