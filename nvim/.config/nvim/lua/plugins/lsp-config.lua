return {
	{
		-- Install mason
		"williamboman/mason.nvim",
		config = function()
			require("mason").setup()
		end,
	},
	{
		"williamboman/mason-lspconfig.nvim",
		config = function()
			require("mason-lspconfig").setup({
				ensure_installed = {
					"lua_ls",
					"ts_ls",
					"bashls",
					"pyright",
					"cssls",
					"html",
					"eslint",
					"emmet_language_server",
					"texlab",
					"jsonls",
					"clangd",
				},
			})
		end,
	},
	{
		"neovim/nvim-lspconfig",
		cond = function()
			if vim.fn.getfsize(vim.fn.expand("%")) > 1024 * 512 then
				return false
			end
			return true
		end,
		config = function()
			-- local capabilities = require("cmp_nvim_lsp").default_capabilities()
			-- local lspconfig = require("lspconfig")

			vim.lsp.enable({
				"lua_ls",
				"ts_ls",
				"bashls",
				"clangd",
				"pyright",
				"cssls",
				"html",
				"eslint",
				"emmet_language_server",
				"texlab",
				"jsonls",
        "asm_lsp",
			})
			vim.lsp.config("emmet_language_server", {
				filetypes = {
					"css",
					"eruby",
					"html",
					"javascript",
					"javascriptreact",
					"less",
					"sass",
					"scss",
					"pug",
					"typescriptreact",
				},
				init_options = {
					showAbbreviationSuggestions = true,
					showExpandedAbbreviation = "always",
					showSuggestionsAsSnippets = true,
				},
			})

			vim.lsp.config("texlab", {
				filetypes = {
					"tex",
					"plaintex",
					"bib",
					-- "markdown",
				},
			})

			vim.lsp.config("jsonls", {
				on_attach = function(client)
					client.server_capabilities.documentFormattingProvider = false
					client.server_capabilities.documentRangeFormattingProvider = false
				end,
			})

			vim.lsp.config("clangd", {
				init_options = {
          BreakBeforeBraces = "Allman",
					BraceWrapping = {
						AfterControlStatement = true,
						AfterFunction = true,
						AfterNamespace = true,
					},
				},
			})

			vim.diagnostic.config({ virtual_text = true })

			local hover = vim.lsp.buf.hover
			---@diagnostic disable-next-line: duplicate-set-field
			vim.lsp.buf.hover = function()
				return hover({
					border = "rounded",
					max_width = math.floor(vim.o.columns * 0.7),
					max_height = math.floor(vim.o.lines * 0.7),
				})
			end

			vim.keymap.set("n", "gK", function()
				local new_config = not vim.diagnostic.config().virtual_text
				vim.diagnostic.config({ virtual_text = new_config })
			end, { desc = "Toggle diagnostic virtual_text" })

			vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
			vim.keymap.set("n", "<leader>df", function()
				vim.diagnostic.open_float({ border = "rounded" })
			end, {})
			vim.keymap.set("n", "gd", vim.lsp.buf.definition, {})
			vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, {})
			vim.keymap.set({ "n", "v" }, "<leader>rn", vim.lsp.buf.rename, {})
		end,
	},
}
