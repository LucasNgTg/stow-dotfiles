return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		local function obsidianWorkspace()
			local default_ws = "/home/August/Documents/notes/"
			local obsidian = require("obsidian")

			local current_buf_name = vim.api.nvim_buf_get_name(0)
			local workspace = obsidian.get_client().current_workspace.name

			if current_buf_name:find(default_ws) then
				return workspace:gsub("^%l", workspace.upper)
			else
				return ""
			end
		end

		require("lualine").setup({
			options = {
				theme = "rose-pine",
			},
			sections = {
				lualine_c = {
					{
						obsidianWorkspace,
						color = { fg = "#c4a7e7" },
						icon = { "󰂺", align = "left", color = { fg = "#c4a7e7" } },
					},
					{ "filename" },
				},
			},
		})
	end,
}
