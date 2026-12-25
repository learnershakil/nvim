---@type LazySpec
return {
  "AstroNvim/astrocommunity",
  { import = "astrocommunity.pack.lua" },
  { import = "astrocommunity.recipes.disable-tabline" },

  -- ⚡ Productivity & UI
  { import = "astrocommunity.motion.flash-nvim" },
  {
    "folke/flash.nvim",
    opts = {
      modes = {
        char = {
          -- Exclude "T" so it does not overwrite BufferTabs toggle in normal mode
          keys = { "f", "F", "t", ";", "," },
        },
      },
    },
  },
  -- LazyGit is built into AstroNvim v5 via toggleterm (<Leader>gg / <Leader>tl)
  { import = "astrocommunity.completion.avante-nvim" },
  { import = "astrocommunity.diagnostics.trouble-nvim" },
  { import = "astrocommunity.motion.harpoon" },
  { import = "astrocommunity.search.nvim-spectre" },
  { import = "astrocommunity.editing-support.todo-comments-nvim" },
  { import = "astrocommunity.motion.mini-surround" },
  { import = "astrocommunity.test.neotest" },
  { import = "astrocommunity.markdown-and-latex.render-markdown-nvim" },

  -- 🌍 Language Packs
  { import = "astrocommunity.pack.cpp" },       -- C, C++
  { import = "astrocommunity.pack.cs" },        -- C#
  { import = "astrocommunity.pack.java" },      -- Java
  { import = "astrocommunity.pack.typescript" },-- JavaScript, TypeScript
  { import = "astrocommunity.pack.rust" },      -- Rust (includes rustaceanvim)
  { import = "astrocommunity.pack.go" },        -- Go
  { import = "astrocommunity.pack.python" },    -- Python
  { import = "astrocommunity.pack.swift" },     -- Swift
  { import = "astrocommunity.pack.html-css" },  -- HTML, CSS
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
      -- Filter out events unsupported in Neovim 0.13 (e.g. 'BufModifiedSet')
      local buffertabs_utils = require "buffertabs.utils"
      buffertabs_utils.events = vim.tbl_filter(
        function(ev) return vim.fn.exists("##" .. ev) == 1 end,
        buffertabs_utils.events
      )

      local buffertabs = require "buffertabs"
      buffertabs.setup {
        -- your config here
      }

      -- Toggle BufferTabs with `T` (Shift + T)
      vim.keymap.set("n", "T", function() buffertabs.toggle() end, { noremap = true, silent = true, desc = "Toggle BufferTabs" })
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
        overrides = function(colors)
          return {
            ["@variable"] = { fg = colors.fg },
            ["@variable.parameter"] = { fg = colors.orange, italic = true },
            ["@variable.member"] = { fg = colors.cyan },
            ["@property"] = { fg = colors.cyan },
            ["@punctuation.bracket"] = { fg = colors.grey },
            ["@punctuation.delimiter"] = { fg = colors.grey },
            ["@punctuation.special"] = { fg = colors.pink },
            ["@tag"] = { fg = colors.blue },
            ["@tag.attribute"] = { fg = colors.cyan },
            ["@tag.delimiter"] = { fg = colors.grey },
            ["@operator"] = { fg = colors.purple },
            ["@keyword.operator"] = { fg = colors.purple },
            ["@lsp.type.variable"] = { fg = colors.fg },
            ["@lsp.type.parameter"] = { fg = colors.orange, italic = true },
            ["@lsp.type.property"] = { fg = colors.cyan },
          }
        end,
      }
      vim.cmd.colorscheme "cyberdream"
    end,
  },
  "wuelnerdotexe/vim-astro",
  -- Note: specific treesitter config removed as packs likely handle ensure_installed. 
  -- If needed, can be re-added or managed via astrocore.
}
