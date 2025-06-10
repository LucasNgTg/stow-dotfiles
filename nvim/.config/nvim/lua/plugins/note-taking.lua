return {
	"epwalsh/obsidian.nvim",
	version = "*", -- recommended, use latest release instead of latest commit
	lazy = true,
	event = {
		"BufReadPre /home/August/Documents/notes/*",
		"BufNewFile /home/August/Documents/notes/*",
	},
	-- Replace the above line with this if you only want to load obsidian.nvim for markdown files in your vault:
	-- event = {
	--   -- If you want to use the home shortcut '~' here you need to call 'vim.fn.expand'.
	--   -- E.g. "BufReadPre " .. vim.fn.expand "~" .. "/my-vault/*.md"
	--   -- refer to `:h file-pattern` for more examples
	--   "BufReadPre path/to/my-vault/*.md",
	--   "BufNewFile path/to/my-vault/*.md",
	-- },
	dependencies = {
		-- Required.
		"nvim-lua/plenary.nvim",
	},
	config = function()
		-- All accented characters

		local function normalizeStr(str)
			local tableAccents = {}
			tableAccents["c3 a0"] = "61"
			tableAccents["c3 a1"] = "61"
			tableAccents["c3 a2"] = "61"
			tableAccents["c3 a3"] = "61"
			tableAccents["c3 a4"] = "61"
			tableAccents["c3 a7"] = "63"
			tableAccents["c3 a8"] = "65"
			tableAccents["c3 a9"] = "65"
			tableAccents["c3 aa"] = "65"
			tableAccents["c3 ab"] = "65"
			tableAccents["c3 ac"] = "69"
			tableAccents["c3 ad"] = "69"
			tableAccents["c3 ae"] = "69"
			tableAccents["c3 af"] = "69"
			tableAccents["c3 b1"] = "6e"
			tableAccents["c3 b2"] = "6f"
			tableAccents["c3 b3"] = "6f"
			tableAccents["c3 b4"] = "6f"
			tableAccents["c3 b5"] = "6f"
			tableAccents["c3 b6"] = "6f"
			tableAccents["c3 b9"] = "75"
			tableAccents["c3 ba"] = "75"
			tableAccents["c3 bb"] = "75"
			tableAccents["c3 bc"] = "75"
			tableAccents["c3 bd"] = "79"
			tableAccents["c3 bf"] = "79"
			tableAccents["c3 80"] = "41"
			tableAccents["c3 81"] = "41"
			tableAccents["c3 82"] = "41"
			tableAccents["c3 83"] = "41"
			tableAccents["c3 84"] = "41"
			tableAccents["c3 87"] = "43"
			tableAccents["c3 88"] = "45"
			tableAccents["c3 89"] = "45"
			tableAccents["c3 8a"] = "45"
			tableAccents["c3 8b"] = "45"
			tableAccents["c3 8c"] = "49"
			tableAccents["c3 8d"] = "49"
			tableAccents["c3 8e"] = "49"
			tableAccents["c3 8f"] = "49"
			tableAccents["c3 91"] = "4e"
			tableAccents["c3 92"] = "4f"
			tableAccents["c3 93"] = "4f"
			tableAccents["c3 94"] = "4f"
			tableAccents["c3 95"] = "4f"
			tableAccents["c3 96"] = "4f"
			tableAccents["c3 99"] = "55"
			tableAccents["c3 9a"] = "55"
			tableAccents["c3 9b"] = "55"
			tableAccents["c3 9c"] = "55"
			tableAccents["c3 9d"] = "59"

			local hexStr = ""

			for i = 1, #str do
				hexStr = hexStr .. string.format("%x", string.byte(str:sub(i, i))) .. " "
			end

			hexStr = vim.fn.trim(hexStr)

			for k, v in pairs(tableAccents) do
				hexStr = hexStr:gsub(k, v)
			end
			return hexStr
				:gsub("%w%w", function(c)
					return string.char(tonumber(c, 16))
				end)
				:gsub(" ", "")
		end

		require("obsidian").setup({
			workspaces = {
				{
					name = "personal",
					path = "~/Documents/notes/personal",
				},
				{
					name = "biology",
					path = "~/Documents/notes/biology",
				},
				{
					name = "chemistry",
					path = "~/Documents/notes/chemistry",
				},
				{
					name = "grammar-pt",
					path = "~/Documents/notes/grammar/grammar-pt",
				},
				{
					name = "geography",
					path = "~/Documents/notes/geography",
				},
				{
					name = "history",
					path = "~/Documents/notes/history",
				},
				{
					name = "literature-pt",
					path = "~/Documents/notes/literature/literature-pt",
				},
				{
					name = "philosophy",
					path = "~/Documents/notes/philosophy",
				},
				{
					name = "physics",
					path = "~/Documents/notes/physics",
				},
				{
					name = "sociology",
					path = "~/Documents/notes/sociology",
				},
			},
			ui = {
				enable = false,
			},
			---@param title string|?
			---@return string
			note_id_func = function(title)
				-- Create note IDs in a Zettelkasten format with a timestamp and a suffix.
				-- In this case a note with the title 'My new note' will be given an ID that looks
				-- like '1657296016-my-new-note', and therefore the file name '1657296016-my-new-note.md'
				local suffix = ""

				if title ~= nil then
					-- If title is given, transform it into valid file name.
					suffix = normalizeStr(title:gsub(" ", "-"):gsub("---", "-"):lower()):gsub("[^A-Za-z0-9-]", "-")
				else
					-- If title is nil, just add 4 random uppercase letters to the suffix.
					for _ = 1, 4 do
						suffix = suffix .. string.char(math.random(65, 90))
					end
				end
				return tostring(os.time()) .. "-" .. suffix
			end,

			-- Optional, customize how note file names are generated given the ID, target directory, and title.
			---@param spec { id: string, dir: obsidian.Path, title: string|? }
			---@return string|obsidian.Path The full path to the new note.
			note_path_func = function(spec)
				-- This is equivalent to the default behavior.
				local path = spec.dir / tostring(spec.id)
				return path:with_suffix(".md")
			end,
		})

		vim.keymap.set("n", "<leader>bn", ":ObsidianNew<CR>", {})
		vim.keymap.set("n", "<leader>bq", ":ObsidianQuickSwitch<CR>", {})
		vim.keymap.set("n", "<leader>bt", ":ObsidianTags<CR>", {})
		vim.keymap.set("n", "<leader>bs", ":ObsidianSearch<CR>", {})
		vim.keymap.set("n", "<leader>bw", ":ObsidianWorkspace<CR>", {})
		vim.keymap.set("v", "<leader>bll", ":ObsidianLink ", {})
		vim.keymap.set("n", "<leader>blb", ":ObsidianBacklinks<CR>", {})

		vim.keymap.set("v", "<leader>bln", '"by:ObsidianLinkNew ', {})

		vim.keymap.set("c", "<CR>", function()
			local reg_b = vim.fn.strtrans(vim.fn.getreg("b"))

			if string.sub(reg_b, -2, -1) == "^@" then
				vim.fn.setreg("b", string.sub(reg_b, 1, -3))
			end

			if string.sub(vim.fn.getcmdline(), 1, 15) == "ObsidianLinkNew" then
				return '<CR>f|ldt]h"bp'
			else
				return "<CR>"
			end
		end, { expr = true })
	end,
}
