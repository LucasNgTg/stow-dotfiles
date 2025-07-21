-- Indentation
vim.cmd("set expandtab")
vim.cmd("set autoindent")
vim.cmd("set tabstop=2")
vim.cmd("set softtabstop=2")
vim.cmd("set shiftwidth=2")

-- Enable colors
vim.cmd("set termguicolors")

-- Keep cursor centralized and display relative line numbers
vim.cmd("set scrolloff=8")
vim.cmd("set rnu")

-- Line wrapping
vim.cmd("set wrap")
vim.cmd("set linebreak")
vim.cmd("set breakindent")

-- Allow WORD motions
vim.cmd("set iskeyword&")

vim.cmd("set conceallevel=1")

-- Disable markdown indentation
vim.g.markdown_recommended_style = 0

vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter" }, {
	pattern = "*.md",
	callback = function()
		vim.cmd("set formatoptions+=ro")
	end,
})

vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter" }, {
	pattern = "*.css",
	callback = function()
		vim.cmd("set formatoptions-=ro")
	end,
})

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Display line number
vim.wo.number = true

vim.o.foldmethod = "marker"
vim.o.foldlevelstart = 99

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

-- Vscode-like tab
local skip_chars = {
	["("] = true,
	[")"] = true,
	["{"] = true,
	["}"] = true,
	["["] = true,
	["]"] = true,
	["<"] = true,
	[">"] = true,
	['"'] = true,
	["'"] = true,
	["`"] = true,
	["´"] = true,
	[" "] = true,
	["*"] = true,
}

vim.keymap.set("i", "<Tab>", function()
	local prev_indent = vim.fn.indent(vim.fn.prevnonblank(vim.fn.line(".")))
	local curr_line = vim.fn.getline(".")
	local curr_col = vim.fn.col(".")

	if vim.fn.strlen(vim.fn.getline(".")) == 0 and prev_indent ~= 0 then
		return string.rep(" ", prev_indent)
	end

	if skip_chars[curr_line:sub(curr_col, curr_col)] then
		return "<Right>"
	end
	return "<Tab>"
end, { expr = true })

vim.keymap.set("i", "<S-Tab>", function()
	local curr_line = vim.fn.getline(".")
	local curr_col = vim.fn.col(".") - 1

	if skip_chars[curr_line:sub(curr_col, curr_col)] then
		return "<Left>"
	end
	return "<Tab>"
end, { expr = true })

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
-- vim.keymap.set("n", "<leader>td", ":bd<CR>", { silent = true })

vim.keymap.set("n", "<leader>ww", ":w<CR>")
vim.keymap.set("n", "<leader>wa", ":wa<CR>")

-- Replace only in block
vim.keymap.set("v", "<leader>sr", ":s/\\%V")

-- Paste image from copied path in markdown
vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter" }, {
	pattern = "*.md",
	callback = function()
		vim.keymap.set("n", "<leader>pi", function()
			local cp_path = vim.fn.getreg("+")
			local img = "![" .. vim.fn.fnamemodify(cp_path, ":t") .. "](" .. cp_path .. ")"

			return "a" .. img .. "<Esc>"
		end, { expr = true })
	end,
})

vim.keymap.set({ "i", "s" }, "<C-h>", "<Left>", { noremap = true })
vim.keymap.set({ "i", "s" }, "<C-l>", "<Right>", { noremap = true })
vim.keymap.set("s", "<BS>", "<C-g>s", { noremap = true })
vim.keymap.set("s", "<CR>", "<C-g>o<Esc>a", { noremap = true })
vim.keymap.set("s", "<S-CR>", "<Esc>i", { noremap = true })
