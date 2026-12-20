--     _____    _
--    |_   _|  | |
--      | | ___| | ___  ___  ___ ___  _ __   ___
--      | |/ _ \ |/ _ \/ __|/ __/ _ \| '_ \ / _ \
--      | |  __/ |  __/\__ \ (_| (_) | |_) |  __/
--      \_/\___|_|\___||___/\___\___/| .__/ \___|
--                                   | |
--                                   |_|

local palette = require("core.palette")

-- ---------- Config ----------
require("telescope").setup({
    -- defaults = {
    --     file_ignore_patterns = { "node_modules", ".git" },
    -- },
})
-- ---------- Config ----------

-- ---------- Keybinds ----------
vim.keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<CR>", { desc = "Find Files" }) -- F: Search Files
vim.keymap.set("n", "<leader>fg", "<cmd>Telescope live_grep<CR>", { desc = "Live Grep" }) -- G: Search Text in Files
vim.keymap.set("n", "<leader>fo", "<cmd>Telescope oldfiles<CR>", { desc = "Old Files" }) -- O: Search Recent Files

vim.keymap.set("n", "<leader>fh", "<cmd>Telescope help_tags<CR>", { desc = "Help Tags" }) -- H: Search Help Tags
vim.keymap.set("n", "<leader>fb", "<cmd>Telescope buffers<CR>", { desc = "Buffers" }) -- B: Search Open Buffers
vim.keymap.set("n", "<leader>fk", "<cmd>Telescope keymaps<CR>", { desc = "Keymaps" }) -- K: Search Keymaps
vim.keymap.set("n", "<leader>fc", "<cmd>Telescope commands<CR>", { desc = "Commands" }) -- C: Search Commands
vim.keymap.set("n", "<leader>fd", "<cmd>Telescope diagnostics<CR>", { desc = "Diagnostics" }) -- D: Search Diagnostics
vim.keymap.set("n", "<leader>fs", "<cmd>Telescope lsp_document_symbols<CR>", { desc = "Document Symbols" }) -- S: Search Document Symbols
vim.keymap.set("n", "<leader>fw", "<cmd>Telescope current_buffer_fuzzy_find<CR>", { desc = "Buffer Search" }) -- W: Search in Current Buffer

-- Z: Zoxide Directory Picker
vim.keymap.set("n", "<leader>fz", function()
    local handle = io.popen("zoxide query -ls")

    if not handle then
        vim.notify("Failed to execute zoxide", vim.log.levels.ERROR)
        return
    end

    local output = handle:read("*a")
    local success = handle:close()

    if not success or output == "" then
        vim.notify("No zoxide directories found", vim.log.levels.WARN)
        return
    end

    local results = {}

    for line in output:gmatch("[^\r\n]+") do
        local path = line:match("^%s*%S+%s+(.+)$")

        if path then
            local display_path = path:gsub(
                "^" .. vim.pesc(vim.env.HOME),
                "~"
            )

            table.insert(results, {
                path = path,
                display = display_path,
            })
        end
    end

    local pickers = require("telescope.pickers")
    local finders = require("telescope.finders")
    local conf = require("telescope.config").values
    local actions = require("telescope.actions")
    local action_state = require("telescope.actions.state")

    pickers.new({
        layout_strategy = "horizontal",
        layout_config = {
            horizontal = {
                preview_width = 0.55,
                width = 0.95,
                height = 0.85,
            },
        },
    }, {
        prompt_title = "Zoxide Directories",
        previewer = require("telescope.previewers").new_buffer_previewer({
            title = "Directory Preview",

            define_preview = function(self, entry)
                local path = entry.value

                local scan = vim.fn.globpath(
                    path,
                    ".*",
                    false,
                    true
                )

                local visible = vim.fn.globpath(
                    path,
                    "*",
                    false,
                    true
                )

                local files = {}

                for _, file in ipairs(visible) do
                    table.insert(files, file)
                end

                for _, file in ipairs(scan) do
                    local name = vim.fn.fnamemodify(file, ":t")

                    if name ~= "." and name ~= ".." then
                        table.insert(files, file)
                    end
                end

                table.sort(files)

                local lines = {
                    "  " .. vim.fn.fnamemodify(path, ":~"),
                    "",
                }

                for _, file in ipairs(files) do
                    local name = vim.fn.fnamemodify(file, ":t")
                    local is_dir = vim.fn.isdirectory(file) == 1

                    table.insert(
                        lines,
                        (is_dir and "  󰉋  " or "  󰈔  ") .. name
                    )
                end

                if #files == 0 then
                    table.insert(lines, "  Empty directory")
                end

                vim.api.nvim_buf_set_lines(
                    self.state.bufnr,
                    0,
                    -1,
                    false,
                    lines
                )

                vim.api.nvim_set_option_value(
                    "filetype",
                    "telescope",
                    { buf = self.state.bufnr }
                )
            end,
        }),

        finder = finders.new_table({
            results = results,

            entry_maker = function(entry)
                local highlights = {}

                for i = 1, #entry.display do
                    local char = entry.display:sub(i, i)

                    if char == "~" then
                        table.insert(highlights, {
                            { i - 1, i },
                            "ZoxideHome",
                        })
                    elseif char == "/" then
                        table.insert(highlights, {
                            { i - 1, i },
                            "ZoxideSlash",
                        })
                    end
                end

                return {
                    value = entry.path,
                    ordinal = entry.display,

                    display = function()
                        return entry.display, highlights
                    end,
                }
            end,
        }),

        sorter = conf.generic_sorter({}),

        attach_mappings = function(prompt_bufnr)
            actions.select_default:replace(function()
                local selection = action_state.get_selected_entry()

                actions.close(prompt_bufnr)

                if selection then
                    vim.cmd.cd(vim.fn.fnameescape(selection.value))
                end
            end)

            return true
        end,
    }):find()
end, { desc = "Zoxide Directories" })

-- Zoxide Colors
vim.api.nvim_set_hl(0, "ZoxideHome", {
    fg = palette.primary,
    bold = true,
})

vim.api.nvim_set_hl(0, "ZoxideSlash", {
    fg = palette.tertiary,
})
-- ---------- Keybinds ----------
