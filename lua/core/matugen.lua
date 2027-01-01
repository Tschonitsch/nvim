--    ___  ___      _
--    |  \/  |     | |
--    | .  . | __ _| |_ _   _  __ _  ___ _ __
--    | |\/| |/ _` | __| | | |/ _` |/ _ \ '_ \
--    | |  | | (_| | |_| |_| | (_| |  __/ | | |
--    \_|  |_/\__,_|\__|\__,_|\__, |\___|_| |_|
--                             __/ |
--                            |___/

-- ---------- Plugins mit eigenen Farben ----------
-- Diese Module lesen ihre Farben nur beim Laden und müssen deshalb neu geladen werden.
local themed_modules = {
	"plugins.lualine",
	"plugins.bufferline",
	"plugins.toggleterm",
	"plugins.telescope",
	"plugins.indent-blankline",
}
-- ---------- Plugins mit eigenen Farben ----------

-- ---------- Plugins neu einfärben ----------
local function reload_plugin_colors()
	-- Palette verwerfen, damit die neue Datei von matugen gelesen wird
	package.loaded["core.palette"] = nil

	for _, module in ipairs(themed_modules) do
		-- Beim Start ist noch nichts geladen, dann passiert hier nichts
		if package.loaded[module] then
			package.loaded[module] = nil

			local ok, err = pcall(require, module)
			if not ok then
				vim.notify("Farben neu laden: " .. module .. ": " .. err, vim.log.levels.ERROR)
			end
		end
	end

	-- Schon geöffnete Terminals behalten sonst ihre alten Farben
	if package.loaded["toggleterm.terminal"] then
		local highlights = require("toggleterm.config").highlights

		for _, term in ipairs(require("toggleterm.terminal").get_all(true)) do
			term.highlights = vim.deepcopy(highlights)
		end
	end
end
-- ---------- Plugins neu einfärben ----------

-- ---------- Theme laden ----------
local function source_matugen()
	vim.cmd("highlight clear")

	local path = vim.fn.stdpath("config") .. "/colors.lua"

	if vim.uv.fs_stat(path) then
		dofile(path)

		vim.g.colors_name = "matugen"

		-- Vor dem ColorScheme-Event, damit die Plugins darin schon die neuen Farben haben
		reload_plugin_colors()

		vim.api.nvim_exec_autocmds("ColorScheme", {
			pattern = "matugen",
		})
	else
		vim.cmd("colorscheme habamax")
	end
end

source_matugen()
-- ---------- Theme laden ----------

-- ---------- Hot Reload ----------
vim.api.nvim_create_autocmd("Signal", {
	pattern = "SIGUSR1",
	callback = function()
		-- Verzögert, aus zwei Gründen: Innerhalb eines Autocmds würde das
		-- ColorScheme-Event nicht ausgelöst, und matugen hat so Zeit,
		-- auch die Palette fertig zu schreiben.
		vim.defer_fn(function()
			source_matugen()
			vim.cmd("redraw!")
		end, 200)
	end,
})
-- ---------- Hot Reload ----------
