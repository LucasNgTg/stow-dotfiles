return {
	"AckslD/nvim-trevJ.lua",
	config = function()
		require("trevj").setup({
			containers = {
				json = {
					object = { final_separator = false, final_end_line = true },
					array = { final_separator = false, final_end_line = true },
				},
				matlab = {
					arguments = { final_separator = false, final_end_line = true },
				},
				html = {
					element = {
            final_separator = false,
            final_end_line = true,
            skip = { start_tag = true }
          },
				},
			},
		})

		vim.keymap.set("n", "<leader>j", function()
			require("trevj").format_at_cursor()
		end)
	end,
}
