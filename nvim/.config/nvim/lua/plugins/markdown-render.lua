return {
	"MeanderingProgrammer/render-markdown.nvim",
	dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
	---@module 'render-markdown'
	---@type render.md.UserConfig
	config = function()
		local md = require("render-markdown")

		local function set_hl(name, guifg)
			vim.cmd("autocmd ColorScheme * highlight " .. name .. " guifg=" .. guifg)
		end

		set_hl("CheckRightArrow", "#f6c177")
		set_hl("CheckImportant", "#eb6f92")
		set_hl("CheckQuestion", "#c4a7e7")
		set_hl("CheckStar", "#f6c177")
		set_hl("CheckGraph", "#ebbcba")
		set_hl("CheckIdea", "#f6c177")
		set_hl("CheckInfo", "#74c7ec")
		set_hl("CheckLocation", "#31748f")
		set_hl("CheckBookmark", "#ebbcba")
		set_hl("CheckNote", "#908caa")
		set_hl("CheckPositive", "#50fa7b")
		set_hl("CheckNegative", "#ff5555")
		set_hl("CheckQuote", "#908caa")
		set_hl("CheckDollar", "#a6e3a1")
		set_hl("CheckRise", "#50fa7b")
		set_hl("CheckFall", "#ff5555")
		set_hl("CheckDate", "#a6e3a1")
		set_hl("CheckTodo", "#908caa")
		set_hl("RenderMarkdownBullet", "#6e6a86")

		md.setup({
			completions = {
				lsp = { enable = true },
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
						rendered = "󰒊 ",
						highlight = "CheckRightArrow",
						scope_highlight = nil,
					},
					-- tilde = {
					-- 	raw = "[~]",
					-- 	rendered = "󰰱",
					-- 	highlight = "Tilde",
					-- 	scope_highlight = nil,
					-- },
					important = {
						raw = "[!]",
						rendered = " ",
						highlight = "CheckImportant",
						scope_highlight = nil,
					},
					question = {
						raw = "[?]",
						rendered = " ",
						highlight = "CheckQuestion",
						scope_highlight = nil,
					},
					star = {
						raw = "[*]",
						rendered = " ",
						highlight = "CheckStar",
						scope_highlight = nil,
					},
					-- idea = {
					--   raw = "[I]",
					--   rendered = "󰛨 ",
					--   highlight = "CheckIdea",
					--   scope_highlight = nil,
					-- },
					info = {
						raw = "[i]",
						rendered = " ",
						highlight = "CheckInfo",
						scope_highlight = nil,
					},
					graph = {
						raw = "[/]",
						rendered = "󰪠 ",
						highlight = "CheckGraph",
						scope_highlight = nil,
					},
					location = {
						raw = "[l]",
						rendered = " ",
						highlight = "CheckLocation",
						scope_highlight = nil,
					},
					bookmark = {
						raw = "[b]",
						rendered = " ",
						highlight = "CheckBookmark",
						scope_highlight = nil,
					},
					note = {
						raw = "[n]",
						rendered = "󰎞 ",
						highlight = "CheckNote",
						scope_highlight = nil,
					},
					positive = {
						raw = "[p]",
						rendered = "󰔓 ",
						highlight = "CheckPositive",
						scope_highlight = nil,
					},
					negative = {
						raw = "[c]",
						rendered = "󰔑 ",
						highlight = "CheckNegative",
						scope_highlight = nil,
					},
					quote = {
						raw = '["]',
						rendered = " ",
						highlight = "CheckQuote",
						scope_highlight = nil,
					},
					dollar = {
						raw = "[S]",
						rendered = " ",
						highlight = "CheckDollar",
						scope_highlight = nil,
					},
					rise = {
						raw = "[u]",
						rendered = "󱦴 ",
						highlight = "CheckRise",
						scope_highlight = nil,
					},
					fall = {
						raw = "[d]",
						rendered = "󱦷 ",
						highlight = "CheckFall",
						scope_highlight = nil,
					},
					date = {
						raw = "[<]",
						rendered = " ",
						highlight = "CheckDate",
						scope_highlight = nil,
					},
					todo = {
						raw = "[-]",
						rendered = " ",
						highlight = "CheckTodo",
						scope_highlight = nil,
					},
					started = {
						raw = "[.]",
						rendered = "󰄗 ",
						highlight = "CheckStarted",
						scope_highlight = nil,
					},
					partial = {
						raw = "[o]",
						rendered = "󱗝 ",
						highlight = "CheckPartial",
						scope_highlight = nil,
					},
				},
			},
			code = {
				sign = false,
				width = "block",
				border = "thin",
			},
			latex = { enabled = false },
			quote = {
				repeat_linebreak = true,
			},
			win_options = {
				showbreak = {
					default = "",
					rendered = "  ",
				},
				breakindent = {
					default = false,
					rendered = true,
				},
				breakindentopt = {
					default = "",
					rendered = "",
				},
			},
		})

		vim.keymap.set("n", "<leader>mt", md.toggle, {})
	end,
}
