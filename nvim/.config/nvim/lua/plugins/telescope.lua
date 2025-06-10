return {
  {
    "nvim-telescope/telescope.nvim",
    tag = "0.1.8",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    config = function()
      local builtin = require("telescope.builtin")

      -- Telescope keymaps
      vim.keymap.set("n", "<leader>ee", builtin.find_files, {})
      vim.keymap.set("n", "<leader>er", builtin.live_grep, {})
      vim.keymap.set("n", "<leader>et", builtin.resume, {})

      require("telescope").setup({

        defaults = {
          mappings = {
            i = {
            },
          },
        },
      })
    end,
  },
  {
    "nvim-telescope/telescope-ui-select.nvim",
    config = function()
      require("telescope").setup({
        extensions = {
          ["ui-select"] = {
            require("telescope.themes").get_dropdown({}),
          },
        },
      })
      require("telescope").load_extension("ui-select")
    end,
  },
}
