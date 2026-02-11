return {
	"epwalsh/obsidian.nvim",
	version = "*", -- recommended, use latest release instead of latest commit
  ft = "markdown",
	lazy = true,
	event = {
		"BufReadPre " .. os.getenv("HOME") .. "/Documents/notes/*",
		"BufNewFile " .. os.getenv("HOME") .. "/Documents/notes/*",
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
		-- Normalize accented chars
    -- normalizeStr {{{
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

			for k, v in pairs(tableAccents) do
				hexStr = hexStr:gsub(k, v)
			end

			return hexStr
				:gsub("%w%w", function(c)
					return string.char(tonumber(c, 16))
				end)
				:gsub(" ", "")
		end
    -- }}}

		require("obsidian").setup({
      -- worksapces {{{
			workspaces = {
				{
					name = "personal",
					path = "~/Documents/notes/personal",
					strict = true,
				},
				{
					name = "biology",
					path = "~/Documents/notes/biology",
					strict = true,
				},
				{
					name = "chemistry",
					path = "~/Documents/notes/chemistry",
					strict = true,
				},
				{
					name = "etapa",
					path = "~/Documents/notes/etapa",
					strict = true,
				},
				{
					name = "grammar-pt",
					path = "~/Documents/notes/grammar/grammar-pt",
					strict = true,
				},
				{
					name = "geography",
					path = "~/Documents/notes/geography",
					strict = true,
				},
				{
					name = "history",
					path = "~/Documents/notes/history",
					strict = true,
				},
				{
					name = "literature-pt",
					path = "~/Documents/notes/literature/literature-pt",
					strict = true,
				},
				{
					name = "math",
					path = "~/Documents/notes/math",
					strict = true,
				},
				{
					name = "philosophy",
					path = "~/Documents/notes/philosophy",
					strict = true,
				},
				{
					name = "physics",
					path = "~/Documents/notes/physics",
					strict = true,
				},
				{
					name = "sociology",
					path = "~/Documents/notes/sociology",
					strict = true,
				},
			},
      -- }}}
			---@diagnostic disable-next-line: missing-fields
			daily_notes = {
				-- Optional, if you keep daily notes in a separate directory.
				folder = "daily",
				-- Optional, if you want to change the date format for the ID of daily notes.
				date_format = "%Y-%m-%d",
				-- Optional, if you want to change the date format of the default alias of daily notes.
				alias_format = "%A, %d %B, %Y",
				-- Optional, default tags to add to each new daily note created.
				default_tags = { "daily-notes" },
				-- Optional, if you want to automatically insert a template from your template directory like 'daily.md'
				template = nil,
			},
			ui = {
				enable = false,
				checkboxes = {
					[" "] = { char = "󰄱", hl_group = "ObsidianTodo", order = 1 },
					["x"] = { char = "", hl_group = "ObsidianDone", order = 2 },
				},
			},
			sort_by = "modified",
			sort_reversed = true,
			---@param title string|?
			---@return string
			note_id_func = function(title)
				-- Create note IDs in a Zettelkasten format with a timestamp and a suffix.
				-- In this case a note with the title 'My new note' will be given an ID that looks
				-- like '1657296016-my-new-note', and therefore the file name '1657296016-my-new-note.md'
				local suffix = ""

				if title ~= nil then
					-- If title is given, transform it into valid file name.
					suffix = normalizeStr(title:gsub(" ", "-"):gsub("%-%-%-", "-")):gsub("[^A-Za-z0-9-]", "-"):lower()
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

			---@param url string
			follow_url_func = function(url)
				vim.ui.open(url)
			end,
			---@param img string
			follow_img_func = function(img)
				vim.ui.open(img, { cmd = { "mupdf" } })
			end,
		})

    vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter" }, {
      pattern = "*.md",
      callback = function ()
        vim.keymap.set("n", "<leader>bo", ":ObsidianOpen<CR>", {})
        vim.keymap.set("n", "<leader>bp", ":ObsidianPasteImg ", {})
        vim.keymap.set("n", "<leader>bn", ":ObsidianNew<CR>", {})
        vim.keymap.set("n", "<leader>bq", ":ObsidianQuickSwitch<CR>", {})
        vim.keymap.set("n", "<leader>bt", ":ObsidianTags<CR>", {})
        vim.keymap.set("n", "<leader>bs", ":ObsidianSearch<CR>", {})
        vim.keymap.set("n", "<leader>bw", ":ObsidianWorkspace<CR>", {})
        vim.keymap.set("v", "<leader>bll", ":ObsidianLink -<CR>", {})
        vim.keymap.set("n", "<leader>blb", ":ObsidianBacklinks<CR>", {})
        vim.keymap.set("n", "<leader>bls", ":ObsidianLinks<CR>", {})

        local prev_reg
        vim.keymap.set("v", "<leader>bln", function()
          -- Remember which register was in use before "b"
          prev_reg = vim.fn.getreg(vim.v.register)
          return '"by:ObsidianLinkNew '
        end, { expr = true })

        -- Prevent selected text from changing when creating a new link with specified title
        vim.keymap.set("c", "<CR>", function()
          local reg_b = vim.fn.strtrans(vim.fn.getreg("b"))
          local enter_key = vim.api.nvim_replace_termcodes("<CR>", true, false, true)

          -- Check if command is ObsidianLinkNew
          if string.sub(vim.fn.getcmdline(), 1, 15) == "ObsidianLinkNew" then
            -- Remove new line character if present
            if string.sub(reg_b, -2, -1) == "^@" then
              vim.fn.setreg("b", string.sub(reg_b, 1, -3))
            end

            -- Restore link text
            vim.api.nvim_feedkeys(enter_key .. 'f|l"_dt]h"bp', "n", false)

            -- Restore active register
            vim.fn.setreg("", prev_reg)
          else
            vim.api.nvim_feedkeys(enter_key, "n", false)
          end
        end)
      end
    })
	end,
}
