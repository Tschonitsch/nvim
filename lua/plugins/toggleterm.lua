--     _____                 _    _____
--    |_   _|               | |  |_   _|
--      | | ___   __ _  __ _| | ___| | ___ _ __ _ __ ___
--      | |/ _ \ / _` |/ _` | |/ _ \ |/ _ \ '__| '_ ` _ \
--      | | (_) | (_| | (_| | |  __/ |  __/ |  | | | | | |
--      \_/\___/ \__, |\__, |_|\___\_/\___|_|  |_| |_| |_|
--                __/ | __/ |
--               |___/ |___/

-- ---------- Colors Import ----------
local palette = require("core.palette")
-- ---------- Colors Import ----------

-- ---------- Keybinds ----------
vim.keymap.set("t", "<A-h>", "<C-\\><C-N>:vertical resize +5<CR>i") -- Alt+h: Resize Left
vim.keymap.set("t", "<A-l>", "<C-\\><C-N>:vertical resize -5<CR>i") -- Alt+l: Resize Right
vim.keymap.set("t", "<A-k>", "<C-\\><C-N>:resize +2<CR>i") -- Alt+k: Resize up
vim.keymap.set("t", "<A-j>", "<C-\\><C-N>:resize -2<CR>i") -- Alt+j: Resize down
-- ---------- Keybinds ----------

-- ---------- Config ----------
require("toggleterm").setup({
	open_mapping = "<C-t>", -- Ctrl + t to open the terminal
	direction = "float", -- vertical, horizontal, foat

	size = function(term)
		return vim.o.columns * 0.35
	end,

	persist_size = false, -- false: Changes size depenting on window size
	shade_terminals = false, -- false: Invis background

    float_opts = {
        border = "rounded", -- rounded, single, double, solid, shadow, none
    },

	highlights = {
		Normal = {
			guibg = "NONE",
		},

        FloatBorder = {
            guifg = palette.primary,
            guibg = "NONE",
        },
	},
})
-- ---------- Config ----------
