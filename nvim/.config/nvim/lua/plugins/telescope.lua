return {
	{
		"nvim-telescope/telescope.nvim",
		tag = "0.1.8",
		dependencies = {
			"nvim-lua/plenary.nvim",
		},
		config = function()
			-- local builtin = require("telescope.builtin")
			-- local frecency = require("telescope").extensions.frecency
			--
			-- Telescope keymaps
			-- vim.keymap.set("n", "<leader>ee", function()
			-- 	frecency.frecency({
			-- 		workspace = "CWD",
			-- 	})
			-- end, {})
			-- vim.keymap.set("n", "<leader>er", builtin.live_grep, {})
			-- vim.keymap.set("n", "<leader>et", builtin.resume, {})
			-- vim.keymap.set("n", "<leader>eb", builtin.buffers, {})
			--
			require("telescope").setup({
				-- defaults = {},
				-- extensions = {
				-- 	frecency = {
				-- 		enabled_prompt_mappings = true,
				-- 	},
				-- },
			})
		end,
	},
	-- {
	-- 	"nvim-telescope/telescope-ui-select.nvim",
 --    enabled = false,
	-- 	config = function()
	-- 		require("telescope").setup({
	-- 			extensions = {
	-- 				["ui-select"] = {
	-- 					require("telescope.themes").get_dropdown({}),
	-- 				},
	-- 			},
	-- 		})
	-- 		require("telescope").load_extension("ui-select")
	-- 	end,
	-- },
	-- {
	-- 	"nvim-telescope/telescope-frecency.nvim",
 --    enabled = false,
	-- 	-- install the latest stable version
	-- 	version = "*",
	-- 	config = function()
	-- 		require("telescope").load_extension("frecency")
	-- 	end,
	-- },
}
