return {
	"nvimtools/none-ls.nvim",
	dependencies = {
		"nvimtools/none-ls-extras.nvim",
	},
	config = function()
		local null_ls = require("null-ls")

		null_ls.setup({
			sources = {
				null_ls.builtins.formatting.black,
				null_ls.builtins.formatting.isort,
				null_ls.builtins.formatting.prettier.with({
					disabled_filetypes = { "html" },
					extra_args = { "--print-width", "100", "--object-wrap", "collapse" },
				}),
				null_ls.builtins.formatting.stylua,
				-- require("none-ls.diagnostics.eslint_d"),
			},
			defaults = {
				border = "rounded",
			},
		})
		vim.keymap.set("n", "<leader>gf", vim.lsp.buf.format, {})
	end,
}
