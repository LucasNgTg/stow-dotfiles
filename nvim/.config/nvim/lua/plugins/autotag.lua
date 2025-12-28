return {
  "windwp/nvim-ts-autotag",
  lazy = false,
  disable = true,
  dependencies = "nvim-treesitter/nvim-treesitter",
  config = function()
    require("nvim-ts-autotag").setup({
      per_filetype = {
        ["markdown"] = {
          enable_close = false,
        },
      },
    })
  end,
}
