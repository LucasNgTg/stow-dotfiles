return {
	"MeanderingProgrammer/render-markdown.nvim",
	dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
	---@module 'render-markdown'
	---@type render.md.UserConfig
	config = function()
		local md = require("render-markdown")

		vim.api.nvim_command("autocmd ColorScheme * highlight ObsidianRightArrow guifg='#f78c6c' guibg=none gui=none")
		vim.api.nvim_command("autocmd ColorScheme * highlight ObsidianTilde guifg='#ff5370' guibg=none gui=none")
		vim.api.nvim_command("autocmd ColorScheme * highlight ObsidianImportant guifg='#d73128' guibg=none gui=none")

		md.setup({
			bullet = {
				right_pad = 1,
				left_pad = 2,
			},
			heading = {
				sign = false,
				width = "block",
				right_pad = 1,
				left_pad = 1,
			},
			link = {
				enabled = true,
				custom = {
					web = { pattern = "^http", icon = "󰖟 " },
					discord = { pattern = "discord%.com", icon = "󰙯 " },
					github = { pattern = "github%.com", icon = "󰊤 " },
					gitlab = { pattern = "gitlab%.com", icon = "󰮠 " },
					google = { pattern = "google%.com", icon = "󰊭 " },
					neovim = { pattern = "neovim%.io", icon = " " },
					reddit = { pattern = "reddit%.com", icon = "󰑍 " },
					stackoverflow = { pattern = "stackoverflow%.com", icon = "󰓌 " },
					wikipedia = { pattern = "wikipedia%.org", icon = "󰖬 " },
					youtube = { pattern = "youtube%.com", icon = "󰗃 " },
				},
			},
			checkbox = {
				custom = {
					rightarrow = {
						raw = "[>]",
						rendered = " ",
						highlight = "ObsidianRightArrow",
						scope_highlight = nil,
					},
					tilde = {
						raw = "[~]",
						rendered = "󰰱 ",
						highlight = "ObsidianTilde",
						scope_highlight = nil,
					},
					important = {
						raw = "[!]",
						rendered = " ",
						highlight = "ObsidianImportant",
						scope_highlight = nil,
					},
				},
			},
			---@param url string
			follow_url_func = function(url)
				vim.ui.open(url)
			end,
			---@param img string
			follow_img_func = function(img)
				vim.fn.jobstart({ "mupdf", img })
			end,
		})

		vim.keymap.set("n", "<leader>mt", function()
			md.toggle()
		end, {})
	end,
}
