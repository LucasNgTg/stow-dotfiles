return {
	{
		-- LSP's
		"hrsh7th/cmp-nvim-lsp",
	},
	{
		-- Snippets
		"L3MON4D3/LuaSnip",
		dependencies = {
			"saadparwaiz1/cmp_luasnip",
			"rafamadriz/friendly-snippets",
		},
	},
	{
		-- Devicons
		"onsails/lspkind-nvim",
	},
	{
		-- Neovim config files
		"folke/lazydev.nvim",
		ft = "lua",
		opts = {
			library = {
				{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
			},
		},
	},
	{
		-- Completions
		"hrsh7th/nvim-cmp",

		-- Extra sources
		dependencies = {
			"roginfarrer/cmp-css-variables",
			"FelipeLema/cmp-async-path",
		},

		opts = function(_, opts)
			opts.sources = opts.sources or {}
			table.insert(opts.sources, {
				name = "lazydev",
				group_index = 0,
			})
		end,

		config = function()
			local cmp = require("cmp")
			require("luasnip.loaders.from_vscode").lazy_load()

			local cmp_autopairs = require("nvim-autopairs.completion.cmp")
			cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())

			local lspkind = require("lspkind")

			cmp.setup({
				snippet = {
					expand = function(args)
						require("luasnip").lsp_expand(args.body)
					end,
				},
				formatting = {
					format = lspkind.cmp_format({
						mode = "symbol_text",
						maxwidth = {
							menu = 50,
							abbr = 50,
						},
						ellipsis_char = "...",
						show_labelDetails = true,

						before = function(entry, vim_item)
							return vim_item
						end,
					}),
				},
				window = {
					completion = cmp.config.window.bordered(),
					documentation = cmp.config.window.bordered(),
				},
				mapping = cmp.mapping.preset.insert({
					["<C-b>"] = cmp.mapping.scroll_docs(-4),
					["<C-f>"] = cmp.mapping.scroll_docs(4),
					["<C-Space>"] = cmp.mapping.complete(),
					["<C-e>"] = cmp.mapping.abort(),
					["<TAB>"] = cmp.mapping.confirm({ select = true }),
				}),
				sources = cmp.config.sources({
					{ name = "css-variables" },
					{ name = "nvim_lsp" },
					{ name = "luasnip" },
					{ name = "html-css" },
				}, {
					{
						name = "async_path",
						option = {
							show_hidden_files_by_default = true,
						},
					},
					{ name = "buffer" },
				}),
			})
		end,
	},
}
