-- New line in normal mode
local function insertNewLine(direction)
	for _ = 1, vim.v.count1 do
		vim.fn.append(vim.fn.line(".") + (direction - 1) / 2, "")
	end
	vim.fn.cursor(vim.fn.line(".") + direction * vim.v.count1, 0)
end

vim.keymap.set("n", "<leader>O", function()
	insertNewLine(-1)
end, {})

vim.keymap.set("n", "<leader>o", function()
	insertNewLine(1)
end, {})

-- local skip_chars = {
-- 	["("] = true,
-- 	[")"] = true,
-- 	["{"] = true,
-- 	["}"] = true,
-- 	["["] = true,
-- 	["]"] = true,
-- 	["<"] = true,
-- 	[">"] = true,
-- 	['"'] = true,
-- 	["'"] = true,
-- 	["`"] = true,
-- 	["´"] = true,
-- 	[" "] = true,
-- 	["*"] = true,
-- 	[","] = true,
-- 	[";"] = true,
-- }

-- Vscode-like tab
vim.keymap.set("i", "<Tab>", function()
	local curr_line_nr = vim.fn.line(".")
	-- local curr_col_nr = vim.fn.col(".")
	-- local curr_line = vim.fn.getline(".")

	local prev_indent = vim.fn.indent(vim.fn.prevnonblank(curr_line_nr))
	local ts_indent = require("nvim-treesitter.indent").get_indent(curr_line_nr)

	if vim.fn.strlen(vim.fn.getline(".")) == 0 then
		if ts_indent > 0 then
			return string.rep(" ", ts_indent)
		end
		if prev_indent > 0 then
			return string.rep(" ", prev_indent)
		end
		return "<Tab>"
	end

	-- if skip_chars[curr_line:sub(curr_col_nr, curr_col_nr)] then
	-- 	return "<Right>"
	-- end

	return "<Tab>"
end, { expr = true })

-- vim.keymap.set("i", "<S-Tab>", function()
-- 	local curr_line = vim.fn.getline(".")
-- 	local curr_col_nr = vim.fn.col(".") - 1
--
-- 	if skip_chars[curr_line:sub(curr_col_nr, curr_col_nr)] then
-- 		return "<Left>"
-- 	end
--
-- 	return "<Tab>"
-- end, { expr = true })

-- Go to new jumping position
vim.keymap.set("n", "<C-p>", "<C-i>", { noremap = true })

-- Start of line
vim.keymap.set({ "n", "v" }, ")", "0", {})
vim.keymap.set({ "n", "v" }, "0", "^", {})

-- Set textwidth on single line and reset
vim.keymap.set("n", "<leader>gw", ":set textwidth=80<CR>gww:set textwidth=0<CR>", { silent = true })

-- Convert character under cursor to hex
vim.keymap.set("n", "<leader>g8", function()
	vim.fn.setreg("g", string.sub(vim.fn.execute("normal! g8"), 2, -2))
	vim.fn.execute('normal! xh"gp')
end)

-- Remove trailing whitespaces across file
vim.keymap.set("n", "<leader>gc", ":%s/\\s\\+$//ge<CR><C-l>", { silent = true })

-- Change split position
vim.keymap.set("n", "<A-h>", "<C-w>h", { noremap = true, silent = true })
vim.keymap.set("n", "<A-j>", "<C-w>j", { noremap = true, silent = true })
vim.keymap.set("n", "<A-k>", "<C-w>k", { noremap = true, silent = true })
vim.keymap.set("n", "<A-l>", "<C-w>l", { noremap = true, silent = true })

-- Move between splits
vim.keymap.set("n", "<C-w>h", "<C-w>H", { noremap = true, silent = true })
vim.keymap.set("n", "<C-w>j", "<C-w>J", { noremap = true, silent = true })
vim.keymap.set("n", "<C-w>k", "<C-w>K", { noremap = true, silent = true })
vim.keymap.set("n", "<C-w>l", "<C-w>L", { noremap = true, silent = true })

-- Resize split
vim.keymap.set("n", "<C-Up>", ":resize +2<CR>")
vim.keymap.set("n", "<C-Down>", ":resize -2<CR>")
vim.keymap.set("n", "<C-Left>", ":vertical resize -2<CR>")
vim.keymap.set("n", "<C-Right>", ":vertical resize +2<CR>")

-- Move blocks of code
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { noremap = true, silent = true })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { noremap = true, silent = true })

-- Indent in visual mode
vim.keymap.set("v", ">", ">gv")
vim.keymap.set("v", "<", "<gv")

-- Move between buffers
vim.keymap.set("n", "<TAB>", ":bn<CR>", { silent = true })
vim.keymap.set("n", "<S-TAB>", ":bp<CR>", { silent = true })

vim.keymap.set("n", "<leader>ww", ":w<CR>")
vim.keymap.set("n", "<leader>wa", ":wa<CR>")

-- Replace only in block
vim.keymap.set("v", "<leader>sr", ":s/\\%V")

-- Paste from clipboard as markdown link
vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter" }, {
	pattern = "*.md",
	callback = function()
		vim.keymap.set("n", "<leader>pi", function()
			local clipboard = vim.fn.getreg("+")
			local link
			local path_formatted = vim.fn.fnamemodify(clipboard, ":t")

			if path_formatted ~= "" then
				link = "[" .. path_formatted .. "](" .. clipboard .. ")"
			else
				link = "[" .. clipboard .. "](" .. clipboard .. ")"
			end

			vim.api.nvim_put({ link }, "b", true, false)
		end)
	end,
})

-- Select mode maps
vim.keymap.set("s", "<BS>", "<C-g>s", { noremap = true })
vim.keymap.set("s", "<CR>", "<C-g>o<Esc>a", { noremap = true })
vim.keymap.set("s", "<S-CR>", "<Esc>i", { noremap = true })

vim.keymap.del("s", "J")
vim.keymap.del("s", "K")
vim.keymap.del("s", "0")

-- Marks
vim.keymap.set("n", "<leader>md", function()
	vim.cmd("delmarks!")
	vim.notify("Local marks deleted")
end, { silent = true })
-- vim.keymap.set("n", "'", "`", {})
-- vim.keymap.set("n", "<leader>'", "'", {})

-- Copy/Cut
vim.keymap.set("v", "<C-S-c>", '"+y', {})
vim.keymap.set("v", "<C-S-x>", '"+d', {})

vim.keymap.set("n", "<leader>cb", function ()
  if vim.o.scrollbind then
    vim.cmd("set noscrollbind")
    vim.cmd("set nocursorbind")
    vim.cmd("set nocursorline")
  else
    vim.cmd("set scrollbind")
    vim.cmd("set cursorbind")
    vim.cmd("set cursorline")
  end
end)
