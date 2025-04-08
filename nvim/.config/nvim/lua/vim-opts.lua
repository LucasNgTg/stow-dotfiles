vim.cmd("set expandtab")
vim.cmd("set autoindent")
vim.cmd("set tabstop=2")
vim.cmd("set softtabstop=2")
vim.cmd("set shiftwidth=2")
vim.cmd("set termguicolors")
vim.cmd("set scrolloff=10")

vim.cmd("set wrap")
vim.cmd("set linebreak")
vim.cmd("set breakindent")

vim.cmd("set iskeyword&")

vim.g.loaded_matchit = 1

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- new line in normal mode
vim.keymap.set("n", "o", 'o<Esc>0"_D', {})
vim.keymap.set("n", "O", 'O<Esc>0"_D', {})

vim.keymap.set("n", "<CR>", "o", {})
vim.keymap.set("n", "<S-CR>", "O", {})

-- tab
vim.keymap.set("n", "<Tab>", "Ai<Esc>==A<BS>", {})

-- beginning of line
vim.keymap.set({"n", "v"}, ")", "0", {})
vim.keymap.set({"n", "v"}, "0", "^", {})

vim.wo.number = true
