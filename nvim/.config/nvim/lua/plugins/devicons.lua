return {
  "nvim-tree/nvim-web-devicons",
  config = function()
    require("nvim-web-devicons").setup({
      override = {
        css = {
          icon = "",
          color = "#663399",
          cterm_color = "91",
          name = "Css",
        },
      },
    })
  end,
}
