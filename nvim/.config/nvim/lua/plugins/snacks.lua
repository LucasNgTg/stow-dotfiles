return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	config = function()
		require("snacks").setup({
			bufdelete = { enabled = true },
			dashboard = { enabled = true },
			git = { enabled = true },
			image = {
				enabled = true,
				doc = {
					max_width = 100,
					max_height = 16,
					inline = false,
				},
				math = {
					latex = {
						packages = {
							"amsmath",
							"amssymb",
							"amsfonts",
							"amscd",
							"mathtools",
							"xcolor",
							"mhchem",
              "chemfig",
							"cancel",
							"siunitx",
							"makecell",
              "textcomp"
						},
					},
				},
			},
			input = { enabled = true },
			notifier = {
				enabled = true,
			},
			picker = {
				formatters = {
					file = {
						filename_first = true,
					},
				},
				matcher = {
					frecency = true,
				},
				sources = {
					files = {
						layout = "telescope",
						matcher = {
							sort_empty = true,
						},
					},
					grep = {
						layout = "telescope",
					},
					grep_buffers = {
						layout = "telescope",
					},
					buffers = {
						layout = "dropdown",
						matcher = {
							frecency = false,
						},
					},
					qflist = {
						layout = "ivy_split",
						on_show = function()
							vim.cmd.stopinsert()
						end,
					},
					marks = {
						layout = "dropdown",
						on_show = function()
							vim.cmd.stopinsert()
						end,
						matcher = {
							frecency = false,
						},
					},
					loclist = {
						layout = "ivy_split",
						on_show = function()
							vim.cmd.stopinsert()
						end,
					},
					icons = {
						layout = "select",
					},
					recent = {
						matcher = {
							frecency = false,
						},
					},
				},
				win = {
					input = {
						keys = {
							["<C-q>"] = { "qflist_picker", mode = { "n", "i" } },
							["<C-l>"] = { "loclist_picker", mode = { "n", "i" } },
						},
					},
				},
				actions = {
					qflist_picker = function(picker)
						Snacks.picker.actions.qflist(picker)
						vim.cmd("cclose")
						Snacks.picker.qflist()
					end,
					loclist_picker = function(picker)
						Snacks.picker.actions.loclist(picker)
						vim.cmd("lclose")
						Snacks.picker.loclist()
					end,
				},
			},
			scroll = {
				enabled = false,
				animate = {
					duration = { step = 5, total = 50 },
				},
			},
			statuscolumn = { enabled = true },
		})

		vim.keymap.set("n", "<leader>gt", Snacks.git.blame_line, {})

		vim.keymap.set("n", "<C-/>", Snacks.terminal.toggle, {})

		vim.keymap.set("n", "<leader>bd", Snacks.bufdelete.delete, {})
		vim.keymap.set("n", "<leader>ba", Snacks.bufdelete.all, {})

		vim.keymap.set("n", "<leader>ee", Snacks.picker.files, {})
		vim.keymap.set("n", "<leader>eb", Snacks.picker.buffers, {})
		vim.keymap.set("n", "<leader>er", Snacks.picker.grep, {})
		vim.keymap.set("n", "<leader>et", Snacks.picker.resume, {})
		vim.keymap.set("n", "<leader>es", Snacks.picker.grep_buffers, {})
		vim.keymap.set("n", "<leader>ew", Snacks.picker.lines, {})
		vim.keymap.set("n", "<leader>ez", Snacks.picker.zoxide, {})
		vim.keymap.set("n", "<leader>em", Snacks.picker.marks, {})
		vim.keymap.set("n", "<leader>eg", Snacks.picker.git_status, {})

		vim.keymap.set("n", "<leader>ii", Snacks.picker.icons, {})
		vim.keymap.set("n", "<leader>qf", function()
			vim.cmd("cclose")
			Snacks.picker.qflist()
		end, {})
		vim.keymap.set("n", "<leader>vh", Snacks.picker.help, {})
		vim.keymap.set("n", "<leader>vk", Snacks.picker.keymaps, {})
		vim.keymap.set("n", "<leader>vn", Snacks.picker.notifications, {})
	end,
}
