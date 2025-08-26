return {
  {
    "github/copilot.vim", -- Required base plugin
    event = "InsertEnter",
  },

  {
    "CopilotC-Nvim/CopilotChat.nvim",
    cmd = { "CopilotChat", "CopilotChatOpen", "CopilotChatToggle" },
    dependencies = {
      { "nvim-lua/plenary.nvim" },
      { "github/copilot.vim" },
    },
    opts = {
      -- Optional custom system prompt (Agent personality)
      -- system_prompt = "You are a helpful AI assistant in Neovim...",
    },
    keys = {
      {
        "<leader>cc",
        function()
          require("CopilotChat").toggle()
        end,
        desc = "Copilot Chat (toggle)",
      },
      {
        "<leader>ce",
        function()
          require("CopilotChat").ask("Explain this code")
        end,
        mode = { "n", "v" },
        desc = "Copilot Explain",
      },
      {
        "<leader>ct",
        function()
          require("CopilotChat").ask("Write tests for this code")
        end,
        mode = { "n", "v" },
        desc = "Copilot Write Tests",
      },
      {
        "<leader>cr",
        function()
          require("CopilotChat").ask("Refactor this code")
        end,
        mode = { "n", "v" },
        desc = "Copilot Refactor",
      },
    },
  },
}
