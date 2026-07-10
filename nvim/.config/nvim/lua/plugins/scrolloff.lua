return {
  "Aasim-A/scrollEOF.nvim",
  -- enabled = false,
  event = { "CursorMoved", "WinScrolled" },
  opts = {},
  config = function()
    require("scrollEOF").setup()
  end,
}
