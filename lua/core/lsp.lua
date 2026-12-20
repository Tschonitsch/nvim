--     _       ______  _____
--    | |     /  ___| | ___ \
--    | |     \ `--.  | |_/ /
--    | |      `--. \ |  __/
--    | |____ /\__/ / | |
--    \_____/ \____/  \_|

local capabilities = require("cmp_nvim_lsp").default_capabilities()

local servers = {
	html = {},
	cssls = {},

    -- javascript
	vtsls = {},
	eslint = {},
	jsonls = {},
	bashls = {
		filetypes = { "bash", "sh", "zsh" },
		settings = {
			bashIde = {
				globPattern = "*@(.sh|.inc|.bash|.command|.zsh|.zshrc|.zshenv|.zprofile|.zlogin|.zlogout)",
			},
		},
	},

    -- Java
	jdtls = {},
	pyright = {},
	marksman = {},
	clangd = {},
    arduino_language_server = {
        cmd = {
            "arduino-language-server",
            "-clangd",
            "/usr/bin/clangd",
            "-cli",
            "/usr/sbin/arduino-cli",
            "-cli-config",
            vim.fn.expand("~/.arduino15/arduino-cli.yaml"),
            "-fqbn",
            "arduino:avr:uno",
        },
        filetypes = { "arduino" },
        root_markers = { "sketch.yaml" },
    },
	qmlls = {
		cmd = {
			"qmlls",
			"-I",
			"/usr/lib/qt6/qml",
			"/usr/share/licenses/quickshell",
		},
		filetypes = { "qml" },
		root_markers = {
			".git",
			"CMakeLists.txt",
		},
	},
	lua_ls = {
		settings = {
			Lua = {
				runtime = {
					version = "LuaJIT",
				},
				workspace = {
					library = {
						vim.api.nvim_get_runtime_file("", true),
						"/usr/share/hypr/stubs",
					},
					checkThirdParty = false,
				},
				diagnostics = {
					globals = { "vim", "hl", "opts" },
				},
			},
		},
	},
}

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local client = vim.lsp.get_client_by_id(args.data.client_id)

		if client then
			client.server_capabilities.semanticTokensProvider = nil
		end
	end,
})

for server, config in pairs(servers) do
	if server ~= "arduino_language_server" then
		config.capabilities = capabilities
	end

	vim.lsp.config(server, config)
	vim.lsp.enable(server)
end
