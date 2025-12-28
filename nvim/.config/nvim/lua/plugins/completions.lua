return {
  {
    -- LSP's
    "hrsh7th/cmp-nvim-lsp",
  },
  {
    -- Snippets
    "L3MON4D3/LuaSnip",
    dependencies = {
      "saadparwaiz1/cmp_luasnip",
      "rafamadriz/friendly-snippets",
    },
  },
  {
    -- Devicons
    "onsails/lspkind-nvim",
  },
  {
    -- Neovim config files
    "folke/lazydev.nvim",
    ft = "lua",
    opts = {
      library = {
        { path = "${3rd}/luv/library", words = { "vim%.uv" } },
      },
    },
  },
  {
    -- Completions
    "hrsh7th/nvim-cmp",

    -- Extra sources
    dependencies = {
      "roginfarrer/cmp-css-variables",
      "FelipeLema/cmp-async-path",
    },

    opts = function(_, opts)
      opts.sources = opts.sources or {}
      table.insert(opts.sources, {
        name = "lazydev",
        group_index = 0,
      })
    end,

    config = function()
      local cmp = require("cmp")
      local lspkind = require("lspkind")
      local luasnip = require("luasnip")
      local cmp_autopairs = require("nvim-autopairs.completion.cmp")
      local handlers = require("nvim-autopairs.completion.handlers")

      require("luasnip.loaders.from_vscode").lazy_load({
        exclude = { "tex", "markdown" },
      })

      -- require("luasnip.loaders.from_vscode").lazy_load({ paths = { "./luasnip" } })
      require("luasnip.loaders.from_lua").lazy_load({ paths = { "./lua/luasnippets/" } })
      require("luasnip").filetype_extend("markdown", { "tex" })
      -- Enable autosnippets
      luasnip.config.setup({ enable_autosnippets = true })

      cmp.event:on(
        "confirm_done",
        cmp_autopairs.on_confirm_done({
          filetypes = {
            ["*"] = {
              ["("] = {
                kind = {
                  cmp.lsp.CompletionItemKind.Function,
                  cmp.lsp.CompletionItemKind.Method,
                },
                handler = handlers["*"],
              },
            },
            markdown = {
              ["{"] = {
                kind = {
                  cmp.lsp.CompletionItemKind.Function,
                  cmp.lsp.CompletionItemKind.Method,
                },
                handler = handlers["*"],
              },
            },
          },
        })
      )

      cmp.setup({
        snippet = {
          expand = function(args)
            require("luasnip").lsp_expand(args.body)
          end,
        },
        formatting = {
          format = function(entry, item)
            local color_item = require("nvim-highlight-colors").format(entry, { kind = item.kind })
            item = require("lspkind").cmp_format({
              -- any lspkind format settings here
              mode = "symbol_text",
              maxwidth = {
                menu = 50,
                abbr = 50,
              },
              ellipsis_char = "...",
              show_labelDetails = true,

              before = function(entry, vim_item)
                vim_item.dup = 0
                return vim_item
              end,
            })(entry, item)
            if color_item.abbr_hl_group then
              item.kind_hl_group = color_item.abbr_hl_group
              item.kind = color_item.abbr
            end
            return item
          end,
        },
        window = {
          completion = cmp.config.window.bordered(),
          documentation = cmp.config.window.bordered(),
        },
        mapping = cmp.mapping.preset.insert({
          ["<C-u>"] = cmp.mapping.scroll_docs(-4),
          ["<C-d>"] = cmp.mapping.scroll_docs(4),
          ["<C-Space>"] = cmp.mapping(function()
            if cmp.visible() then
              cmp.abort()
            else
              cmp.complete()
            end
          end),

          ["<S-Space>"] = cmp.mapping(function(fallback)
            if luasnip.expandable() then
              ---@diagnostic disable-next-line: missing-parameter
              luasnip.expand()
            elseif luasnip.choice_active() then
              if #luasnip.get_current_choices() < 3 then
                luasnip.change_choice()
              else
                require("luasnip.extras.select_choice")()
              end
            else
              fallback()
            end
          end, { "i", "s" }),

          ["<CR>"] = cmp.mapping({
            i = function(fallback)
              if cmp.visible() and cmp.get_active_entry() then
                cmp.confirm({ behavior = cmp.ConfirmBehavior.Replace, select = false })
              else
                fallback()
              end
            end,
            s = cmp.mapping.confirm({ select = true }),
          }),

          ["<Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_next_item()
            elseif luasnip.locally_jumpable(1) then
              luasnip.jump(1)
            else
              fallback()
            end
          end, { "i", "s" }),

          ["<S-Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_prev_item()
            elseif luasnip.locally_jumpable(-1) then
              luasnip.jump(-1)
            else
              fallback()
            end
          end, { "i", "s" }),
        }),
        sources = cmp.config.sources({
          { name = "css-variables" },
          { name = "html-css" },
          { name = "render-markdown" },
          { name = "nvim_lsp" },
          {
            name = "luasnip",
            option = {
              show_autosnippets = false,
            },
          },
          {
            name = "async_path",
            option = {
              show_hidden_files_by_default = true,
            },
          },
        }),
      })
    end,
  },
}
