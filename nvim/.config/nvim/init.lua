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
