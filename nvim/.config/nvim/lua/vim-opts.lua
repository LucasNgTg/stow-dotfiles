vim.cmd("set expandtab")
vim.cmd("set autoindent")
vim.cmd("set tabstop=2")
vim.cmd("set softtabstop=2")
vim.cmd("set shiftwidth=2")
vim.cmd("set termguicolors")

vim.cmd("set scrolloff=8")
vim.cmd("set rnu")

vim.cmd("set wrap")
vim.cmd("set linebreak")
vim.cmd("set breakindent")

vim.cmd("set iskeyword&")

vim.cmd("set conceallevel=1")

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- new line in normal mode
vim.keymap.set("n", "<leader>o", 'o<Esc>0"_D', {})
vim.keymap.set("n", "<leader>O", 'O<Esc>0"_D', {})

-- vscode tab
vim.keymap.set("i", "<Tab>", function()
  local current_line = vim.fn.line(".")
	local prev_indent = vim.fn.indent(current_line - 1)
	if vim.fn.strlen(vim.fn.getline(".")) == 0 and prev_indent ~= 0 then
		return string.rep(" ", prev_indent)
	else
		return "<Tab>"
	end
end, { expr = true })

-- go to new jumping position
vim.keymap.set("n", "<C-p>", "<C-i>", { noremap = true })

-- start of line
vim.keymap.set({ "n", "v" }, ")", "0", {})
vim.keymap.set({ "n", "v" }, "0", "^", {})

vim.keymap.set("n", "<leader>gq", ":set textwidth=80<CR>gqq:set textwidth=0<CR>", { silent = true })

vim.keymap.set("n", "<leader>g8", function()
	vim.fn.setreg("g", string.sub(vim.fn.execute("normal! g8"), 2, -2))
  vim.fn.execute('normal! xh"gp')
end)

vim.wo.number = true
