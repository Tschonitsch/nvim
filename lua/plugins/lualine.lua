--     _                 _ _
--    | |               | (_)
--    | |    _   _  __ _| |_ _ __   ___
--    | |   | | | |/ _` | | | '_ \ / _ \
--    | |___| |_| | (_| | | | | | |  __/
--    \_____/\__,_|\__,_|_|_|_| |_|\___|

local c = require("core.palette")

-- ---------- Hintergrund der Leiste ----------
-- Fest aus der StatusLine-Farbe gebaut statt theme = "auto", damit der
-- Hintergrund beim Neustart und beim Hot Reload gleich aussieht.
local statusline = vim.api.nvim_get_hl(0, { name = "StatusLine", link = false })

-- nvim_get_hl liefert Zahlen, lualine erwartet aber "#rrggbb"
local function to_hex(color)
    return color and string.format("#%06x", color) or "NONE"
end

local bar = { fg = to_hex(statusline.fg), bg = to_hex(statusline.bg) }

local bar_theme = {}
for _, mode in ipairs({ "normal", "insert", "visual", "replace", "command", "terminal", "inactive" }) do
    bar_theme[mode] = { a = bar, b = bar, c = bar }
end
-- ---------- Hintergrund der Leiste ----------

require("lualine").setup({

    options = {
        theme = bar_theme,
        globalstatus = true,
        component_separators = { left = "", right = "" },
        section_separators = { left = "", right = "" },
    },

    sections = {

        -- LEFT
        lualine_a = {
            {
                "mode",
                icon = "",
                separator = { left = ""; right = "" },
                right_padding = 1,
                color = {
                    fg = c.on_primary,
                    bg = c.primary,
                    gui = "bold",
                }
            },
        },

        lualine_b = {
            {
                "filename",
                icon = "",
                separator = { right = "" },
                file_status = true,
                path = 1,
                symbols = {
                    modified = " ●",
                    readonly = " ",
                    unnamed = "[No Name]",
                    newfile = " ",
                },
                color = {
                    fg = c.primary,
                    bg = c.inverse_primary,
                    gui = "bold",
                },
            },
        },

        lualine_c = {
            {
                "branch",
                icon = "󰊢",
                separator = { right = "" },
                color = {
                    fg = c.secondary,
                    bg = c.primary_container,
                }
            },
            {
                "diff",
                symbols = {
                    added = " ",
                    modified = " ",
                    removed = " ",
                },
            },
            {
                "diagnostics",
                separator = { right = "" },
                sources = { "nvim_diagnostic" },
                symbols = {
                    error = " ",
                    warn = " ",
                    info = " ",
                    hint = "󰌵 ",
                },
                color = {
                    fg = c.tertiary,
                    bg = c.on_tertiary,
                }
            },
        },
        -- RIGHT
        lualine_x = {
            {
                function()
                    local clients = vim.lsp.get_clients({ bufnr = 0 })
                    if #clients == 0 then
                        return "󰅚 No LSP"
                    end

                    local names = {}
                    for _, client in ipairs(clients) do
                        table.insert(names, client.name)
                    end

                    return " " .. table.concat(names, ", ")
                end,
                separator = { left = "" },
                color = {
                    fg = c.tertiary,
                    bg = c.on_tertiary,
                },
            },
            {
                "filetype",
                icon_only = false,
                separator = { left = "" },
                color = {
                    fg = c.secondary,
                    bg = c.primary_container,
                },
                icon = { align = "left" },
            },
        },

        lualine_y = {
            {
                "progress",
                icon = "󰦪",
                separator = { left = "" },
                color = {
                    fg = c.primary,
                    bg = c.inverse_primary,
                    gui = "bold",
                }
            },
        },

        lualine_z = {
            {
                "location",
                icon = "󰍒",
                separator = { left = ""; right = "" },
                left_padding = 2,
                color = {
                    fg = c.on_primary,
                    bg = c.primary,
                    gui = "bold",
                }
            },
        },
    },

    inactive_sections = {
        lualine_a = {},
        lualine_b = {
            { "filename", path = 1 },
        },
        lualine_c = {},
        lualine_x = {
            "filetype",
        },
        lualine_y = {},
        lualine_z = {
            "location",
        },
    },

    extensions = {
        "lazy",
        "mason",
        "toggleterm",
    },
})
