return {
	{
		"nvim-treesitter/nvim-treesitter",
		build = ":TSUpdate",
    disable = true,
		config = function()
			local configs = require("nvim-treesitter.configs")
			---@diagnostic disable-next-line: missing-fields
			configs.setup({
				auto_install = true,
				highlight = {
					enable = true,
				},
				indent = { enable = false },
			})
		end,
	},
}
