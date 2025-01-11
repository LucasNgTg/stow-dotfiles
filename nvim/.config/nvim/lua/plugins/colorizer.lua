return {
	"norcalli/nvim-colorizer.lua",
	name = "colorizer",
	config = function()
		require("colorizer").setup({
			"*",
		}, { css = true })
	end,
}
