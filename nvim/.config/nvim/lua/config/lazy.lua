-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- Make sure to setup `mapleader` and `maplocalleader` before
-- loading lazy.nvim so that mappings are correct.
-- This is also a good place to setup other settings (vim.opt)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

local plugins = {
    { "rose-pine/neovim", name = "rose-pine" },
    {
    'nvim-telescope/telescope.nvim', tag = '0.1.8',
     dependencies = { 'nvim-lua/plenary.nvim' }
    },
    {"nvim-treesitter/nvim-treesitter", build = ":TSUpdate"},
    { 'norcalli/nvim-colorizer.lua', name = "colorizer" }
}
local opts = {}

-- Setup lazy.nvim
require("lazy").setup(plugins, opts)
local builtin = require("telescope.builtin")
vim.keymap.set('n', '<C-s>', builtin.find_files, {})
vim.keymap.set('n', '<C-S-s>', builtin.live_grep, {})

local configs = require("nvim-treesitter.configs")

configs.setup({
    ensure_installed = {"lua", "javascript", "html"},
    highlight = { enable = true },
    indent = { enable = true }
})

require('colorizer').setup({
    '*';
})

require("rose-pine").setup()
vim.cmd.colorscheme "rose-pine"
