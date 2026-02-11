return {
	"nvim-neo-tree/neo-tree.nvim",
	branch = "v3.x",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-tree/nvim-web-devicons",
		"MunifTanjim/nui.nvim",
		"folke/snacks.nvim",
	},
	config = function()
		vim.keymap.set("n", "<leader>ef", ":Neotree filesystem reveal left<CR>", { silent = true })

		local function on_move(data)
			Snacks.rename.on_rename_file(data.source, data.destination)
		end
		local events = require("neo-tree.events")

		require("neo-tree").setup({

			filesystem = {
        hijack_netrw_behavior = "disabled",
				filtered_items = {
					visible = true,
					hide_dotfiles = false,
					hide_gitignores = false,
					hide_hidden = false,
				},
			},
			event_handlers = {
				{
					event = "file_open_requested",
					handler = function()
						require("neo-tree.command").execute({ action = "close" })
					end,
				},
				{ event = events.FILE_MOVED, handler = on_move },
				{ event = events.FILE_RENAMED, handler = on_move },
			},
			window = {
				mappings = {
					["Y"] = {
						function(state)
							-- NeoTree is based on [NuiTree](https://github.com/MunifTanjim/nui.nvim/tree/main/lua/nui/tree)
							-- The node is based on [NuiNode](https://github.com/MunifTanjim/nui.nvim/tree/main/lua/nui/tree#nuitreenode)
							local node = state.tree:get_node()
							local filepath = node:get_id()
							local filename = node.name
							local modify = vim.fn.fnamemodify

							local results = {
								filepath,
								modify(filepath, ":."),
								modify(filepath, ":~"),
								filename,
								modify(filename, ":r"),
								modify(filename, ":e"),
							}

							vim.ui.select({
								"Absolute path: " .. results[1],
								"Path relative to CWD: " .. results[2],
								"Path relative to HOME: " .. results[3],
								"Filename: " .. results[4],
								"Filename without extension: " .. results[5],
								"Extension of the filename: " .. results[6],
							}, { prompt = "Choose to copy to clipboard:" }, function(_, idx)
								if idx then
									local result = results[idx]
									vim.fn.setreg("+", result)
									vim.notify("Copied: " .. result)
								end
							end)
						end,
						desc = "Copy path to clipboard",
					},
					["gY"] = {
						function(state)
							local node = state.tree:get_node()
							local filepath = node:get_id()
							local filename = node.name
							local modify = vim.fn.fnamemodify

							local results = {
								filepath,
								modify(filepath, ":."),
								modify(filepath, ":~"),
								filename,
								modify(filename, ":r"),
								modify(filename, ":e"),
							}

							vim.ui.select({
								"Absolute path: " .. results[1],
								"Path relative to CWD: " .. results[2],
								"Path relative to HOME: " .. results[3],
								"Filename: " .. results[4],
								"Filename without extension: " .. results[5],
								"Extension of the filename: " .. results[6],
							}, { prompt = "Choose to copy to clipboard:" }, function(_, copy_idx)
								if copy_idx then
									local result = results[copy_idx]
									vim.fn.setreg("+", result)
									vim.notify("Copied: " .. result)
									local cp_path = vim.fn.getreg("+")
									local link = "[" .. vim.fn.fnamemodify(cp_path, ":t") .. "](" .. cp_path .. ")"

									vim.ui.select({
										"Raw: " .. results[copy_idx],
										"Markdown Link: " .. link,
										"Markdown Image: !" .. link,
									}, { prompt = "Choose to paste:" }, function(_, paste_idx)
										if paste_idx then
											require("neo-tree.command").execute({ action = "close" })
											if paste_idx == 1 then
												vim.api.nvim_put({ results[copy_idx] }, "b", true, true)
											elseif paste_idx == 2 then
												vim.api.nvim_put({ link }, "b", true, true)
											elseif paste_idx == 3 then
												vim.api.nvim_put({ "!" .. link }, "b", true, true)
											end
										end
									end)
								end
							end)
							require("neo-tree.sources.filesystem.commands").clear_filter(state)
						end,
						desc = "Copy path and paste in buffer",
					},
          ["l"] = { "set_root" },
          ["h"] = { "navigate_up" }
				},
			},
		})
	end,
}
