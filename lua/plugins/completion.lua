-- ╔══════════════════════════════════════════════════════════════════════════╗
-- ║                          COMPLETION                                       ║
-- ║                  Blink.cmp - Fast async completion                        ║
-- ╚══════════════════════════════════════════════════════════════════════════╝

return {
  -- ════════════════════════════════════════════════════════════════════════
  -- Blink.cmp (Modern completion engine)
  -- ════════════════════════════════════════════════════════════════════════
  {
    "saghen/blink.cmp",
    version = "*",
    event = "InsertEnter",
    dependencies = {
      "rafamadriz/friendly-snippets",
      {
        "L3MON4D3/LuaSnip",
        version = "v2.*",
        build = "make install_jsregexp",
      },
    },
    opts = {
      keymap = {
        preset = "default",
        ["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
        ["<C-e>"] = { "hide", "fallback" },
        ["<CR>"] = { "accept", "fallback" },
        ["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
        ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
        ["<C-n>"] = { "select_next", "fallback" },
        ["<C-p>"] = { "select_prev", "fallback" },
        ["<C-b>"] = { "scroll_documentation_up", "fallback" },
        ["<C-f>"] = { "scroll_documentation_down", "fallback" },
      },
      
      appearance = {
        use_nvim_cmp_as_default = false,
        nerd_font_variant = "mono",
      },
      
      completion = {
        accept = {
          auto_brackets = { enabled = true },
        },
        menu = {
          border = "rounded",
          winblend = 0,
          draw = {
            columns = {
              { "kind_icon" },
              { "label", "label_description", gap = 1 },
            },
          },
        },
        documentation = {
          auto_show = true,
          auto_show_delay_ms = 200,
          window = {
            border = "rounded",
            winblend = 0,
          },
        },
        ghost_text = {
          enabled = true,
        },
        list = {
          selection = {
            preselect = true,
            auto_insert = true,
          },
        },
      },
      
      sources = {
        default = { "lsp", "path", "snippets", "buffer" },
      },
      
      signature = {
        enabled = true,
        window = {
          border = "rounded",
          winblend = 0,
        },
      },
      
      snippets = {
        expand = function(snippet)
          require("luasnip").lsp_expand(snippet)
        end,
        active = function(filter)
          if filter and filter.direction then
            return require("luasnip").jumpable(filter.direction)
          end
          return require("luasnip").in_snippet()
        end,
        jump = function(direction)
          require("luasnip").jump(direction)
        end,
      },
    },
  },

  -- ════════════════════════════════════════════════════════════════════════
  -- LuaSnip (Snippet Engine)
  -- ════════════════════════════════════════════════════════════════════════
  {
    "L3MON4D3/LuaSnip",
    lazy = true,
    dependencies = {
      "rafamadriz/friendly-snippets",
    },
    config = function()
      local luasnip = require("luasnip")
      
      luasnip.setup({
        history = true,
        delete_check_events = "TextChanged",
        region_check_events = "CursorMoved",
      })
      
      -- Load VSCode-style snippets
      require("luasnip.loaders.from_vscode").lazy_load()
    end,
  },

  -- ════════════════════════════════════════════════════════════════════════
  -- Friendly Snippets (Snippet collection)
  -- ════════════════════════════════════════════════════════════════════════
  {
    "rafamadriz/friendly-snippets",
    lazy = true,
  },
}
