return {

	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		local function obsidianWorkspace()
			local default_ws = os.getenv("HOME") .. "/Documents/notes/"
			local obsidian = require("obsidian")

			local current_buf_name = vim.api.nvim_buf_get_name(0)
			local workspace = obsidian.get_client().current_workspace.name

			if current_buf_name:find(default_ws) then
				return workspace:gsub("^%l", workspace.upper)
			else
				return ""
			end
		end

    local function modeColor()
      local colors = {
        n = "lualine_b_normal",
        i = "lualine_b_insert",
        v = "lualine_b_visual"
      }

      return colors[vim.fn.mode()]
    end

		require("lualine").setup({
			options = {
				theme = "rose-pine",
			},
			sections = {
				lualine_b = {
					{ "branch" },
					{ "diff" },
					{ "diagnostics" },
					{
						obsidianWorkspace,
						color = { fg = "#c4a7e7" },
						icon = { "󰂺", align = "left", color = { fg = "#c4a7e7" } },
					},
				},
				lualine_c = {
					{ "buffers" },
				},
			},
		})
	end,
}
