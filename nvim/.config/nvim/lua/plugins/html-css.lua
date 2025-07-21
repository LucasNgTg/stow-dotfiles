return {
	"Jezda1337/nvim-html-css",
	dependencies = {
		"neovim/nvim-lspconfig",
		"hrsh7th/nvim-cmp",
		"nvim-treesitter/nvim-treesitter",
		"nvim-lua/plenary.nvim",
	}, -- Use this if you're using nvim-cmp
	config = function()
		require("html-css").setup({
			enable_on = {
				"html",
				"htmldjango",
				"tsx",
				"jsx",
				"erb",
				"svelte",
				"vue",
				"blade",
				"php",
				"templ",
				"astro",
			},
			handlers = {
				definition = {
					bind = "gd",
				},
				hover = {
					bind = "K",
					wrap = true,
					border = "rounded",
					position = "cursor",
				},
			},
			documentation = {
				auto_show = true,
			},
			style_sheets = {},
			notify = false,
		})
	end,
}
