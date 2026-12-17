return {
	{
		"saghen/blink.cmp",
		opts = {
			keymap = {
				preset = "default",
				["<CR>"] = { "accept", "fallback" },
			},
			appearance = { nerd_font_variant = "mono" },
			sources = {
				default = { "lsp", "path", "snippets", "buffer" },
				providers = {
					lsp = { fallbacks = { "snippets", "buffer" } },
					buffer = { min_keyword_length = 3 },
				},
			},
			fuzzy = { implementation = "prefer_rust_with_warning" },
			completion = {
				menu = { border = "rounded", draw = { columns = { { "kind_icon" }, { "label", "label_description", gap = 1 } } } },
				documentation = { auto_show = true, auto_show_delay_ms = 250, window = { border = "rounded" } },
				ghost_text = { enabled = true },
			},
			signature = { enabled = true, window = { border = "rounded" } },
		},
	},
	{
		"windwp/nvim-ts-autotag",
		ft = { "html", "javascript", "javascriptreact", "typescript", "typescriptreact", "vue", "xml" },
		opts = {
			opts = {
				 enable_close = true,
				 enable_rename = true,
				 enable_close_on_slash = true,
			},
		},
	},
	{
		"neovim/nvim-lspconfig",
		dependencies = { "mason-org/mason.nvim", "mason-org/mason-lspconfig.nvim" },
		opts = {
			servers = {
				lua_ls = { settings = { Lua = { completion = { callSnippet = "Replace" }, diagnostics = { globals = { "vim" } } } } },
				basedpyright = {},
				vtsls = {},
				jsonls = {},
				yamlls = {},
				bashls = {},
				html = {},
				cssls = {},
				clangd = {},
			},
		},
	},
	{
		"nvim-neo-tree/neo-tree.nvim",
		keys = {
			{ "<leader>e", "<cmd>Neotree toggle<cr>", desc = "Toggle project tree" },
			{ "<leader>E", "<cmd>Neotree reveal<cr>", desc = "Reveal current file in tree" },
		},
		opts = {
			close_if_last_window = true,
			filesystem = { filtered_items = { hide_dotfiles = false, hide_gitignored = true } },
			window = { width = 32, mappings = { ["h"] = "close_node", ["l"] = "open" } },
		},
	},
	{
		"folke/noice.nvim",
		opts = { presets = { bottom_search = true, command_palette = true, long_message_to_split = true } },
	},
}
