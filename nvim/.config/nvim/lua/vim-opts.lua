vim.cmd("set expandtab")
vim.cmd("set autoindent")
vim.cmd("set tabstop=2")
vim.cmd("set softtabstop=2")
vim.cmd("set shiftwidth=2")
vim.cmd("set termguicolors")

vim.g.loaded_matchit = 1

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

vim.cmd('nnoremap o o<Esc>0"_D')
vim.cmd('nnoremap O O<Esc>0"_D')

vim.wo.number = true
