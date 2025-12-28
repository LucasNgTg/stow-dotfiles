return {
  -- "catgoose/nvim-colorizer.lua",
  -- event = "BufReadPre",
  -- config = function()
  --   require("colorizer").setup({
  --     filetypes = {
  --       "*",
  --       css = {
  --         names = true,
  --       },
  --     },
  --     user_default_options = {
  --       css = true,
  --       names = false,
  --     },
  --   })
  -- end,
  "brenoprata10/nvim-highlight-colors",
  config = function()
    require("nvim-highlight-colors").setup({
      render = "virtual",
      enable_named_colors = false,
    })
  end,
}
