-- ╔══════════════════════════════════════════════════════════════════════════╗
-- ║                           AI ASSISTANCE                                   ║
-- ║               Copilot.lua with completion integration                     ║
-- ╚══════════════════════════════════════════════════════════════════════════╝

return {
  -- ════════════════════════════════════════════════════════════════════════
  -- Copilot (AI Completions)
  -- ════════════════════════════════════════════════════════════════════════
  {
    "zbirenbaum/copilot.lua",
    cmd = "Copilot",
    event = "InsertEnter",
    build = ":Copilot auth",
    opts = {
      suggestion = {
        enabled = true,
        auto_trigger = true,
        debounce = 75,
        keymap = {
          accept = "<M-l>", -- Alt+l to accept
          accept_word = "<M-w>",
          accept_line = "<M-e>",
          next = "<M-]>",
          prev = "<M-[>",
          dismiss = "<C-]>",
        },
      },
      panel = {
        enabled = true,
        auto_refresh = true,
        keymap = {
          jump_prev = "[[",
          jump_next = "]]",
          accept = "<CR>",
          refresh = "gr",
          open = "<M-CR>",
        },
        layout = {
          position = "bottom",
          ratio = 0.4,
        },
      },
      filetypes = {
        yaml = true,
        markdown = true,
        help = false,
        gitcommit = true,
        gitrebase = false,
        hgcommit = false,
        svn = false,
        cvs = false,
        ["."] = false,
      },
      copilot_node_command = "node",
      server_opts_overrides = {},
    },
  },

  -- ════════════════════════════════════════════════════════════════════════
  -- Copilot integration with blink.cmp (Optional)
  -- ════════════════════════════════════════════════════════════════════════
  {
    "zbirenbaum/copilot-cmp",
    dependencies = { "zbirenbaum/copilot.lua" },
    config = function()
      require("copilot_cmp").setup()
    end,
  },

  -- ════════════════════════════════════════════════════════════════════════
  -- Copilot Chat
  -- ════════════════════════════════════════════════════════════════════════
  {
    "CopilotC-Nvim/CopilotChat.nvim",
    branch = "main",
    cmd = {
      "CopilotChat",
      "CopilotChatOpen",
      "CopilotChatClose",
      "CopilotChatToggle",
      "CopilotChatReset",
      "CopilotChatSave",
      "CopilotChatLoad",
      "CopilotChatDebugInfo",
    },
    dependencies = {
      { "zbirenbaum/copilot.lua" },
      { "nvim-lua/plenary.nvim" },
    },
    opts = {
      model = "gpt-4o",
      question_header = "## User ",
      answer_header = "## Copilot ",
      error_header = "## Error ",
      separator = "───",
      show_folds = true,
      show_help = true,
      auto_follow_cursor = true,
      auto_insert_mode = true,
      clear_chat_on_new_prompt = false,
      highlight_selection = true,
      context = "buffers",
      window = {
        layout = "vertical",
        width = 0.5,
        height = 0.5,
        relative = "editor",
        border = "rounded",
        title = " Copilot Chat ",
        footer = nil,
        row = nil,
        col = nil,
        zindex = 1,
      },
      mappings = {
        complete = {
          detail = "Use @<Tab> or /<Tab> for options.",
          insert = "<Tab>",
        },
        close = {
          normal = "q",
          insert = "<C-c>",
        },
        reset = {
          normal = "<C-r>",
          insert = "<C-r>",
        },
        submit_prompt = {
          normal = "<CR>",
          insert = "<C-CR>",
        },
        accept_diff = {
          normal = "<C-y>",
          insert = "<C-y>",
        },
        yank_diff = {
          normal = "gy",
        },
        show_diff = {
          normal = "gd",
        },
        show_system_prompt = {
          normal = "gp",
        },
        show_user_selection = {
          normal = "gs",
        },
      },
    },
    keys = {
      -- Toggle chat
      { "<leader>cc", "<cmd>CopilotChatToggle<cr>", desc = "Copilot Chat Toggle" },
      
      -- Quick chat with prompt
      {
        "<leader>cq",
        function()
          local input = vim.fn.input("Quick Chat: ")
          if input ~= "" then
            require("CopilotChat").ask(input)
          end
        end,
        desc = "Copilot Quick Chat",
      },
      
      -- Explain code
      {
        "<leader>ce",
        function()
          require("CopilotChat").ask("Please explain how this code works in detail.")
        end,
        mode = { "n", "v" },
        desc = "Copilot Explain",
      },
      
      -- Review code
      {
        "<leader>cr",
        function()
          require("CopilotChat").ask("Please review this code for potential bugs, performance issues, and suggest improvements.")
        end,
        mode = { "n", "v" },
        desc = "Copilot Review",
      },
      
      -- Fix code
      {
        "<leader>cx",
        function()
          require("CopilotChat").ask("There is a problem in this code. Please identify and fix it.")
        end,
        mode = { "n", "v" },
        desc = "Copilot Fix",
      },
      
      -- Optimize code
      {
        "<leader>co",
        function()
          require("CopilotChat").ask("Please optimize this code for better performance.")
        end,
        mode = { "n", "v" },
        desc = "Copilot Optimize",
      },
      
      -- Add documentation
      {
        "<leader>cd",
        function()
          require("CopilotChat").ask("Please add documentation comments to this code.")
        end,
        mode = { "n", "v" },
        desc = "Copilot Document",
      },
      
      -- Write tests
      {
        "<leader>ct",
        function()
          require("CopilotChat").ask("Please generate comprehensive unit tests for this code.")
        end,
        mode = { "n", "v" },
        desc = "Copilot Tests",
      },
      
      -- Refactor code
      {
        "<leader>cR",
        function()
          require("CopilotChat").ask("Please refactor this code to be more readable and maintainable.")
        end,
        mode = { "n", "v" },
        desc = "Copilot Refactor",
      },
      
      -- Debug info
      { "<leader>cD", "<cmd>CopilotChatDebugInfo<cr>", desc = "Copilot Debug Info" },
      
      -- Reset chat
      { "<leader>cX", "<cmd>CopilotChatReset<cr>", desc = "Copilot Reset Chat" },
    },
    config = function(_, opts)
      local chat = require("CopilotChat")
      
      -- Create custom prompts for common development tasks
      opts.prompts = {
        -- General
        Explain = {
          prompt = "/COPILOT_EXPLAIN Write a detailed explanation for the selected code.",
        },
        Review = {
          prompt = "/COPILOT_REVIEW Review the selected code and provide feedback.",
        },
        Fix = {
          prompt = "/COPILOT_GENERATE There is a problem in this code. Rewrite it with the bug fixed.",
        },
        Optimize = {
          prompt = "/COPILOT_GENERATE Optimize the selected code for better performance.",
        },
        Docs = {
          prompt = "/COPILOT_GENERATE Add documentation comments to the selected code.",
        },
        Tests = {
          prompt = "/COPILOT_GENERATE Generate unit tests for the selected code.",
        },
        Refactor = {
          prompt = "/COPILOT_GENERATE Refactor the selected code to improve clarity and readability.",
        },
        
        -- Web Development
        ReactComponent = {
          prompt = "/COPILOT_GENERATE Convert this to a well-structured React component with proper TypeScript types.",
        },
        APIEndpoint = {
          prompt = "/COPILOT_GENERATE Create a REST API endpoint for this functionality with error handling.",
        },
        
        -- Python/ML
        PythonType = {
          prompt = "/COPILOT_GENERATE Add Python type hints to this code.",
        },
        Docstring = {
          prompt = "/COPILOT_GENERATE Add Google-style docstrings to this Python code.",
        },
        
        -- Web3
        SolidityAudit = {
          prompt = "/COPILOT_REVIEW Audit this Solidity code for security vulnerabilities.",
        },
        GasOptimize = {
          prompt = "/COPILOT_GENERATE Optimize this Solidity code for gas efficiency.",
        },
      }
      
      chat.setup(opts)
    end,
  },
}
