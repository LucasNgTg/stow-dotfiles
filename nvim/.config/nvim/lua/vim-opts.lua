vim.cmd("set expandtab")
vim.cmd("set tabstop=4")
vim.cmd("set softtabstop=4")
vim.cmd("set shiftwidth=4")
vim.cmd("set termguicolors")

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Keymaps
vim.keymap.set("n", "<leader>h", ":nohlsearch<CR>")
vim.keymap.set("n", "<C-M-j>", "yyp")
vim.keymap.set("n", "<C-M-k>", "yyP")

vim.wo.number = true
