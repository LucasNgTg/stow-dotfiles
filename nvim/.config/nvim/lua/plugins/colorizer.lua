return {
  "catgoose/nvim-colorizer.lua",
  event = "BufReadPre",
  config = function()
    require("colorizer").setup({
      filetypes = {
        "*",
        css = {
          names = true,
        },
      },
      user_default_options = {
        css = true,
        names = false,
      },
    })
  end,
}
