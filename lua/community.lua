---@type LazySpec
return {
  "AstroNvim/astrocommunity",
  { import = "astrocommunity.pack.lua" },
  { import = "astrocommunity.recipes.disable-tabline" },

  -- ⚡ Productivity & UI
  { import = "astrocommunity.motion.flash" },
  { import = "astrocommunity.git.lazygit" },
  { import = "astrocommunity.completion.avante" },
  { import = "astrocommunity.diagnostics.trouble-nvim" },
  { import = "astrocommunity.workflow.harpoon" },
  { import = "astrocommunity.search.nvim-spectre" },
  { import = "astrocommunity.editing.todo-comments-nvim" },
  { import = "astrocommunity.editing.mini-surround" },
  { import = "astrocommunity.test.neotest" },
  { import = "astrocommunity.markdown.render-markdown" },

  -- 🌍 Language Packs
  { import = "astrocommunity.pack.cpp" },       -- C, C++
  { import = "astrocommunity.pack.cs" },        -- C#
  { import = "astrocommunity.pack.java" },      -- Java
  { import = "astrocommunity.pack.typescript" },-- JavaScript, TypeScript
  { import = "astrocommunity.pack.rust" },      -- Rust (includes rustaceanvim)
  { import = "astrocommunity.pack.go" },        -- Go
  { import = "astrocommunity.pack.python" },    -- Python
  { import = "astrocommunity.pack.swift" },     -- Swift
  { import = "astrocommunity.pack.html_css" },  -- HTML, CSS
  { import = "astrocommunity.pack.toml" },      -- TOML (Solana config)
  { import = "astrocommunity.pack.json" },      -- JSON

  -- 🎨 Custom UI Configuration
  {
    "tomiis4/BufferTabs.nvim",
    dependencies = {
      "nvim-tree/nvim-web-devicons", -- optional
    },
    lazy = false,
    config = function()
      local buffertabs = require "buffertabs"
      buffertabs.setup {
        -- your config here
      }

      -- Toggle BufferTabs with `t`
      vim.keymap.set("n", "t", function() buffertabs.toggle() end, { desc = "Toggle BufferTabs" })
    end,
  },
  {
    "sphamba/smear-cursor.nvim",
    opts = {},
  },
  {
    "scottmckendry/cyberdream.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("cyberdream").setup {
        variant = "dark",
        transparent = true,
        colors = {
          -- make text lighter
          fg = "#eeeeee", -- very light gray
          dark = {
            fg = "#ffffff", -- pure white for dark variant
          },
        },
      }
      vim.cmd.colorscheme "cyberdream"
    end,
  },
  "wuelnerdotexe/vim-astro",
  -- Note: specific treesitter config removed as packs likely handle ensure_installed. 
  -- If needed, can be re-added or managed via astrocore.
}
