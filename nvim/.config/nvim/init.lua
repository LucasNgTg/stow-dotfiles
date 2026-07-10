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

-- Insert comment leader in markdown
vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter" }, {
	pattern = "*.md",
	callback = function()
		vim.cmd("set formatoptions+=ro")
	end,
})

-- Insert comment leader in python
vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter" }, {
	pattern = "*.py",
	callback = function()
		vim.cmd("set formatoptions+=ro")
	end,
})

-- Don't insert comment leader in CSS
vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter" }, {
	pattern = "*.css",
	callback = function()
		vim.cmd("set formatoptions-=ro")
	end,
})

-- Go to the line on which the cursor was when the file was last closed
--[[ vim.api.nvim_create_autocmd("BufReadPost", {
  pattern = "*",
  callback = function ()
    local last_line = vim.fn.line("'\"")
    if last_line > 1 and last_line <= vim.fn.line("$") then
      vim.fn.execute("normal! g`\"")
    end
  end
}) ]]

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Display line number
vim.wo.number = true

vim.o.foldmethod = "marker"
vim.o.foldlevelstart = 99

vim.o.gdefault = true

require("config.lazy")

function Transparent(color)
  color = color or "rose-pine"
  vim.cmd.colorscheme(color)

  vim.api.nvim_set_hl(0, "Normal", { fg = "#e0def4", bg = "none", ctermbg = "none" })
  vim.api.nvim_set_hl(0, "NormalNC", { fg = "#e0def4", bg = "none" })
  vim.api.nvim_set_hl(0, "NormalFloat", { fg = "#e0def4", bg = "none" })
  vim.api.nvim_set_hl(0, "FloatBorder", { fg = "#524f67", bg = "none" })
  vim.api.nvim_set_hl(0, "TelescopeBorder", { fg = "#524f67", bg = "none" })
  vim.api.nvim_set_hl(0, "TelescopeNormal", { fg = "#e0def4", bg = "none" })
  vim.api.nvim_set_hl(0, "LazyNormal", { fg = "#e0def4", bg = "#1f1d2e" })
  vim.api.nvim_set_hl(0, "MasonNormal", { fg = "#e0def4", bg = "#1f1d2e" })
  vim.api.nvim_set_hl(0, "FloatTitle", { fg="#9ccfd8", bg = "none", bold = true })
end

Transparent()
