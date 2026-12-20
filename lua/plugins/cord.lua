--     _____               _ 
--    /  __ \             | |
--    | /  \/ ___  _ __ __| |
--    | |    / _ \| '__/ _` |
--    | \__/\ (_) | | | (_| |
--     \____/\___/|_|  \__,_|

-- ---------- Config ----------
require("cord").setup({

    variables = true, -- Enable string templates

    -- ---------- Editor ----------
    editor = {
        client = "neovim", -- vim, neovim, lunarvim, nvchad, astrovim, lazyvim
        tooltip = "just use neovim",
        -- icon = "", -- Custom URL or assed ID
    },
    -- ---------- Editor ----------

    -- ---------- Display ----------
    display = {
        theme = "minecraft", -- default, atom, catppuccin, minecraft, void, classic
        flavor = "accent", -- dark, light, accent
        view = "auto", -- full, asset, editor, auto
        swap_fields = false, -- show the workspace name above the file name
        swap_icons = false,  -- editor icon becomes the large image, file icon the small one
    },
    -- ---------- Display ----------

    -- ---------- Timestamp ----------
    timestamp = {
        enabled = true, -- boolean
        reset_on_idle = false, -- Reset timestamp when entering idle state
        reset_on_change = false, -- Reset timestamp when presence changes
        shared = false, -- Synchronize timestamps between clients
    },
    -- ---------- Timestamp ----------

    -- ---------- Idle ----------
    idle = {
        enabled = true,
        timeout = 300000, -- Milliseconds before marking the session as idle
        show_status = true, -- Show idle status in presence, or hide the presence
        ignore_focus = true, -- Show idle despite Neovim having focus
        unidle_on_focus = true, -- Unidle the session when Neovim gains focus
        smart_idle = true, -- When an instance goes idle, it switches to show the most recent active one, When an instance goes idle, it switches to show the most recent active one
        -- details = "Idling" -- Details shown when idle
        details = function(opts)
            return 'Taking a break from ' .. opts.workspace
        end,
        state = 'Be right back', -- State shown when idle
        tooltip = "💤", -- Tooltip shown when hovering over idle icon
        -- icon = "" -- Custom icon URL or asset ID
    },
    -- ---------- Idle ----------

    -- ---------- Text ----------
    text = {
        default = "Using Neovim", -- Default text for all unspecified text options
        workspace = "In ${workspace}",
        viewing = "Viewing ${filename}",
        editing = "Editing ${filename}",
        file_browser = "Browsing files in ${name}",
        plugin_manager = "Managing plugins in ${name}",
        lsp = "Configuring LSP in ${name}",
        docs = "Reading ${name}",
        vcs = "Committing changes in ${name}",
        note = "Taking notes in ${note}",
        debug = "Debugging in ${name}",
        test = "Testing in ${name}",
        diagnostics = "Fixing problems in ${name}",
        games = "Playing ${name}",
        terminal = "Running commands in ${name}",
        dashboard = "Home",
    },
    -- ---------- Text ----------

    -- ---------- Advanced ----------
    advanced = {
        discord = {
            reconnect = {
                enabled = true,
            },
        },
    },
    -- ---------- Advanced ----------

})
-- ---------- Config ----------
