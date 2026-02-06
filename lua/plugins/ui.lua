-- ╔══════════════════════════════════════════════════════════════════════════╗
-- ║                           UI & THEME                                      ║
-- ║              Catppuccin with true transparency + Lualine                  ║
-- ╚══════════════════════════════════════════════════════════════════════════╝

return {
  -- ════════════════════════════════════════════════════════════════════════
  -- Catppuccin Theme (Vibrant with Transparency)
  -- ════════════════════════════════════════════════════════════════════════
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    lazy = false,
    opts = {
      flavour = "mocha", -- latte, frappe, macchiato, mocha
      transparent_background = true,
      show_end_of_buffer = false,
      term_colors = true,
      dim_inactive = {
        enabled = false,
        shade = "dark",
        percentage = 0.15,
      },
      no_italic = false,
      no_bold = false,
      no_underline = false,
      styles = {
        comments = { "italic" },
        conditionals = { "italic", "bold" },
        loops = { "bold" },
        functions = { "bold" },
        keywords = { "italic", "bold" },
        strings = {},
        variables = {},
        numbers = { "bold" },
        booleans = { "bold", "italic" },
        properties = {},
        types = { "bold" },
        operators = { "bold" },
      },
      -- Enhanced color overrides for more vibrancy
      color_overrides = {
        mocha = {
          -- Slightly more saturated/vibrant colors
          rosewater = "#f5e0dc",
          flamingo = "#f2cdcd",
          pink = "#f5c2e7",
          mauve = "#cba6f7",
          red = "#f38ba8",
          maroon = "#eba0ac",
          peach = "#fab387",
          yellow = "#f9e2af",
          green = "#a6e3a1",
          teal = "#94e2d5",
          sky = "#89dceb",
          sapphire = "#74c7ec",
          blue = "#89b4fa",
          lavender = "#b4befe",
        },
      },
      integrations = {
        blink_cmp = true,
        cmp = true,
        flash = true,
        gitsigns = true,
        harpoon = true,
        lsp_trouble = true,
        markdown = true,
        mason = true,
        mini = true,
        native_lsp = {
          enabled = true,
          virtual_text = {
            errors = { "italic" },
            hints = { "italic" },
            warnings = { "italic" },
            information = { "italic" },
          },
          underlines = {
            errors = { "undercurl" },
            hints = { "undercurl" },
            warnings = { "undercurl" },
            information = { "undercurl" },
          },
          inlay_hints = {
            background = true,
          },
        },
        neotree = true,
        noice = true,
        notify = true,
        rainbow_delimiters = true,
        semantic_tokens = true,
        telescope = {
          enabled = true,
        },
        treesitter = true,
        treesitter_context = true,
        which_key = true,
        indent_blankline = {
          enabled = true,
          scope_color = "lavender",
          colored_indent_levels = false,
        },
      },
      custom_highlights = function(colors)
        return {
          -- True transparency for Normal and Float
          Normal = { bg = "NONE" },
          NormalNC = { bg = "NONE" },
          NormalFloat = { bg = "NONE" },
          FloatBorder = { bg = "NONE", fg = colors.blue },
          FloatTitle = { bg = "NONE", fg = colors.blue, bold = true },
          
          -- Transparent backgrounds for various UI elements
          SignColumn = { bg = "NONE" },
          LineNr = { bg = "NONE", fg = colors.overlay0 },
          CursorLineNr = { bg = "NONE", fg = colors.peach, bold = true },
          CursorLine = { bg = colors.surface0 },
          
          -- ═══════════════════════════════════════════════════════
          -- Enhanced Syntax Highlighting (Vibrant & Colorful)
          -- ═══════════════════════════════════════════════════════
          
          -- Keywords (purple/mauve - bold & italic)
          ["@keyword"] = { fg = colors.mauve, bold = true, italic = true },
          ["@keyword.function"] = { fg = colors.mauve, bold = true, italic = true },
          ["@keyword.return"] = { fg = colors.mauve, bold = true, italic = true },
          ["@keyword.operator"] = { fg = colors.mauve, bold = true },
          ["@keyword.conditional"] = { fg = colors.mauve, bold = true, italic = true },
          ["@keyword.repeat"] = { fg = colors.mauve, bold = true, italic = true },
          ["@keyword.import"] = { fg = colors.mauve, italic = true },
          
          -- Functions (blue - bold)
          ["@function"] = { fg = colors.blue, bold = true },
          ["@function.call"] = { fg = colors.blue, bold = true },
          ["@function.method"] = { fg = colors.blue, bold = true },
          ["@function.method.call"] = { fg = colors.blue, bold = true },
          ["@function.builtin"] = { fg = colors.peach, bold = true },
          ["@function.macro"] = { fg = colors.teal, bold = true },
          
          -- Methods (sapphire - bold) 
          ["@method"] = { fg = colors.sapphire, bold = true },
          ["@method.call"] = { fg = colors.sapphire, bold = true },

          -- Strings (green)
          ["@string"] = { fg = colors.green },
          ["@string.documentation"] = { fg = colors.green, italic = true },
          ["@string.regex"] = { fg = colors.peach },
          ["@string.escape"] = { fg = colors.pink, bold = true },
          ["@string.special"] = { fg = colors.pink },
          
          -- Variables (text/white - clear and readable)
          ["@variable"] = { fg = colors.text },
          ["@variable.builtin"] = { fg = colors.red, italic = true },
          ["@variable.parameter"] = { fg = colors.maroon, italic = true },
          ["@variable.member"] = { fg = colors.lavender },
          
          -- Types (yellow - bold)
          ["@type"] = { fg = colors.yellow, bold = true },
          ["@type.builtin"] = { fg = colors.yellow, bold = true, italic = true },
          ["@type.definition"] = { fg = colors.yellow, bold = true },
          
          -- Classes & Constructors (peach/yellow)
          ["@constructor"] = { fg = colors.sapphire, bold = true },
          ["@class"] = { fg = colors.yellow, bold = true },
          
          -- Constants & Numbers (peach)
          ["@constant"] = { fg = colors.peach, bold = true },
          ["@constant.builtin"] = { fg = colors.peach, bold = true, italic = true },
          ["@number"] = { fg = colors.peach, bold = true },
          ["@number.float"] = { fg = colors.peach, bold = true },
          ["@boolean"] = { fg = colors.peach, bold = true, italic = true },
          
          -- Properties & Fields (lavender)
          ["@property"] = { fg = colors.lavender },
          ["@field"] = { fg = colors.lavender },
          
          -- Operators (sky)
          ["@operator"] = { fg = colors.sky, bold = true },
          
          -- Punctuation (overlay2 - subtle)
          ["@punctuation.bracket"] = { fg = colors.overlay2 },
          ["@punctuation.delimiter"] = { fg = colors.overlay2 },
          ["@punctuation.special"] = { fg = colors.sky },
          
          -- Comments (overlay0 - italic)
          ["@comment"] = { fg = colors.overlay0, italic = true },
          ["@comment.todo"] = { fg = colors.yellow, bg = colors.surface0, bold = true },
          ["@comment.note"] = { fg = colors.blue, bg = colors.surface0, bold = true },
          ["@comment.warning"] = { fg = colors.peach, bg = colors.surface0, bold = true },
          ["@comment.error"] = { fg = colors.red, bg = colors.surface0, bold = true },
          
          -- Tags (HTML/JSX)
          ["@tag"] = { fg = colors.mauve, bold = true },
          ["@tag.attribute"] = { fg = colors.teal, italic = true },
          ["@tag.delimiter"] = { fg = colors.sky },
          
          -- Namespace
          ["@namespace"] = { fg = colors.lavender, italic = true },
          ["@module"] = { fg = colors.lavender, italic = true },
          
          -- Annotations
          ["@attribute"] = { fg = colors.yellow, italic = true },
          ["@annotation"] = { fg = colors.yellow, italic = true },
          
          -- ═══════════════════════════════════════════════════════
          -- Rainbow Delimiters (Colorful brackets)
          -- ═══════════════════════════════════════════════════════
          RainbowDelimiterRed = { fg = colors.red },
          RainbowDelimiterYellow = { fg = colors.yellow },
          RainbowDelimiterBlue = { fg = colors.blue },
          RainbowDelimiterOrange = { fg = colors.peach },
          RainbowDelimiterGreen = { fg = colors.green },
          RainbowDelimiterViolet = { fg = colors.mauve },
          RainbowDelimiterCyan = { fg = colors.teal },
          
          -- ═══════════════════════════════════════════════════════
          -- UI Transparency
          -- ═══════════════════════════════════════════════════════
          
          -- Telescope transparency
          TelescopeNormal = { bg = "NONE" },
          TelescopeBorder = { bg = "NONE", fg = colors.blue },
          TelescopePromptNormal = { bg = "NONE" },
          TelescopePromptBorder = { bg = "NONE", fg = colors.mauve },
          TelescopePromptTitle = { bg = "NONE", fg = colors.mauve, bold = true },
          TelescopePreviewTitle = { bg = "NONE", fg = colors.green, bold = true },
          TelescopeResultsTitle = { bg = "NONE", fg = colors.blue, bold = true },
          
          -- Neo-tree transparency
          NeoTreeNormal = { bg = "NONE" },
          NeoTreeNormalNC = { bg = "NONE" },
          NeoTreeFloatBorder = { bg = "NONE", fg = colors.blue },
          
          -- Which-key transparency
          WhichKeyFloat = { bg = "NONE" },
          
          -- Noice transparency
          NoiceCmdlinePopup = { bg = "NONE" },
          NoiceCmdlinePopupBorder = { bg = "NONE", fg = colors.lavender },
          
          -- Pmenu (completion popup)
          Pmenu = { bg = colors.surface0 },
          PmenuSel = { bg = colors.surface1, fg = colors.text, bold = true },
          PmenuSbar = { bg = colors.surface0 },
          PmenuThumb = { bg = colors.overlay0 },
          
          -- Indent guides
          IblIndent = { fg = colors.surface1 },
          IblScope = { fg = colors.lavender },
        }
      end,
    },
    config = function(_, opts)
      require("catppuccin").setup(opts)
      vim.cmd.colorscheme("catppuccin")
    end,
  },

  -- ════════════════════════════════════════════════════════════════════════
  -- Lualine (Status Line)
  -- ════════════════════════════════════════════════════════════════════════
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = function()
      local colors = require("catppuccin.palettes").get_palette("mocha")
      
      return {
        options = {
          theme = "catppuccin",
          globalstatus = true,
          component_separators = { left = "", right = "" },
          section_separators = { left = "", right = "" },
          disabled_filetypes = {
            statusline = { "dashboard", "alpha", "starter" },
          },
        },
        sections = {
          lualine_a = {
            {
              "mode",
              fmt = function(str)
                return str:sub(1, 1)
              end,
            },
          },
          lualine_b = {
            { "branch", icon = "" },
            {
              "diff",
              symbols = { added = " ", modified = " ", removed = " " },
            },
          },
          lualine_c = {
            {
              "diagnostics",
              symbols = {
                error = " ",
                warn = " ",
                info = " ",
                hint = " ",
              },
            },
            { "filetype", icon_only = true, separator = "", padding = { left = 1, right = 0 } },
            {
              "filename",
              path = 1, -- relative path
              symbols = {
                modified = "●",
                readonly = "",
                unnamed = "[No Name]",
              },
            },
          },
          lualine_x = {
            {
              function()
                local ok, copilot = pcall(require, "copilot.api")
                if ok then
                  local status = copilot.status.data
                  if status.status == "InProgress" then
                    return "󰚩 "
                  elseif status.status == "Normal" then
                    return "󰚩"
                  end
                end
                return ""
              end,
              color = { fg = colors.green },
            },
            {
              function()
                local buf_clients = vim.lsp.get_clients({ bufnr = 0 })
                if #buf_clients == 0 then
                  return ""
                end
                local names = {}
                for _, client in ipairs(buf_clients) do
                  if client.name ~= "copilot" then
                    table.insert(names, client.name)
                  end
                end
                if #names > 0 then
                  return " " .. table.concat(names, ", ")
                end
                return ""
              end,
            },
          },
          lualine_y = {
            { "encoding" },
            { "fileformat" },
            { "progress" },
          },
          lualine_z = {
            { "location" },
          },
        },
        extensions = { "neo-tree", "lazy", "trouble", "mason", "toggleterm" },
      }
    end,
  },

  -- ════════════════════════════════════════════════════════════════════════
  -- Bufferline (Tab Line)
  -- ════════════════════════════════════════════════════════════════════════
  {
    "akinsho/bufferline.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons", "catppuccin/nvim" },
    config = function()
      local bufferline_opts = {
        options = {
          mode = "buffers",
          themable = true,
          diagnostics = "nvim_lsp",
          diagnostics_indicator = function(count, level)
            local icon = level:match("error") and " " or " "
            return " " .. icon .. count
          end,
          offsets = {
            {
              filetype = "neo-tree",
              text = "File Explorer",
              highlight = "Directory",
              text_align = "left",
            },
          },
          show_buffer_icons = true,
          show_buffer_close_icons = true,
          show_close_icon = true,
          show_tab_indicators = true,
          separator_style = "thin",
          always_show_bufferline = false,
        },
      }
      
      -- Safely try to load catppuccin bufferline highlights
      local ok, catppuccin_bufferline = pcall(require, "catppuccin.groups.integrations.bufferline")
      if ok then
        bufferline_opts.highlights = catppuccin_bufferline.get()
      end
      
      require("bufferline").setup(bufferline_opts)
    end,
  },

  -- ════════════════════════════════════════════════════════════════════════
  -- Indent Guides
  -- ════════════════════════════════════════════════════════════════════════
  {
    "lukas-reineke/indent-blankline.nvim",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      indent = {
        char = "│",
        tab_char = "│",
      },
      scope = {
        enabled = true,
        show_start = true,
        show_end = false,
      },
      exclude = {
        filetypes = {
          "help",
          "alpha",
          "dashboard",
          "neo-tree",
          "Trouble",
          "trouble",
          "lazy",
          "mason",
          "notify",
          "toggleterm",
          "lazyterm",
        },
      },
    },
    main = "ibl",
  },

  -- ════════════════════════════════════════════════════════════════════════
  -- Dashboard (Start Screen)
  -- ════════════════════════════════════════════════════════════════════════
  {
    "goolord/alpha-nvim",
    event = "VimEnter",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      local alpha = require("alpha")
      local dashboard = require("alpha.themes.dashboard")

      -- Header
      dashboard.section.header.val = {
        "                                                     ",
        "  ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗ ",
        "  ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║ ",
        "  ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║ ",
        "  ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║ ",
        "  ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║ ",
        "  ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝ ",
        "                                                     ",
        "         ⚡ Full Stack • ML/DL • Web3 ⚡              ",
        "                                                     ",
      }

      -- Buttons
      dashboard.section.buttons.val = {
        dashboard.button("f", "󰈞  Find file", ":Telescope find_files <CR>"),
        dashboard.button("e", "  New file", ":ene <BAR> startinsert <CR>"),
        dashboard.button("r", "󰊄  Recent files", ":Telescope oldfiles <CR>"),
        dashboard.button("g", "󰊄  Find text", ":Telescope live_grep <CR>"),
        dashboard.button("c", "  Configuration", ":e ~/.config/nvim/init.lua <CR>"),
        dashboard.button("h", "󰛢  Harpoon", function()
          require("harpoon").ui:toggle_quick_menu(require("harpoon"):list())
        end),
        dashboard.button("l", "󰒲  Lazy", ":Lazy<CR>"),
        dashboard.button("m", "  Mason", ":Mason<CR>"),
        dashboard.button("q", "  Quit", ":qa<CR>"),
      }

      -- Footer
      dashboard.section.footer.val = function()
        local stats = require("lazy").stats()
        return "⚡ " .. stats.count .. " plugins loaded in " .. string.format("%.2f", stats.startuptime) .. "ms"
      end

      -- Colors
      dashboard.section.header.opts.hl = "AlphaHeader"
      dashboard.section.buttons.opts.hl = "AlphaButtons"
      dashboard.section.footer.opts.hl = "AlphaFooter"

      alpha.setup(dashboard.opts)
    end,
  },
}
