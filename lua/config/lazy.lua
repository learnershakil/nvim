-- ╔══════════════════════════════════════════════════════════════════════════╗
-- ║                           LAZY.NVIM BOOTSTRAP                             ║
-- ║                     Plugin Manager Configuration                          ║
-- ╚══════════════════════════════════════════════════════════════════════════╝

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- ════════════════════════════════════════════════════════════════════════
-- Load options before plugins
-- ════════════════════════════════════════════════════════════════════════
require("config.options")

-- ════════════════════════════════════════════════════════════════════════
-- Setup lazy.nvim
-- ════════════════════════════════════════════════════════════════════════
require("lazy").setup({
  spec = {
    -- Import all plugin files
    { import = "plugins" },
  },
  
  defaults = {
    lazy = true,  -- Lazy load all plugins by default
    version = false, -- Always use latest git commit
  },
  
  install = {
    colorscheme = { "catppuccin", "tokyonight", "habamax" },
  },
  
  checker = {
    enabled = true,
    notify = false,
    frequency = 86400, -- Check once per day
  },
  
  change_detection = {
    enabled = true,
    notify = false,
  },
  
  ui = {
    size = { width = 0.8, height = 0.8 },
    wrap = true,
    border = "rounded",
    title = " 󰒲 Lazy.nvim ",
    title_pos = "center",
    pills = true,
    icons = {
      cmd = " ",
      config = "",
      event = "",
      ft = " ",
      init = " ",
      import = " ",
      keys = " ",
      lazy = "󰒲 ",
      loaded = "●",
      not_loaded = "○",
      plugin = " ",
      runtime = " ",
      require = "󰢱 ",
      source = " ",
      start = "",
      task = "✔ ",
      list = {
        "●",
        "➜",
        "★",
        "‒",
      },
    },
  },
  
  performance = {
    cache = {
      enabled = true,
    },
    reset_packpath = true,
    rtp = {
      reset = true,
      disabled_plugins = {
        "gzip",
        "matchit",
        "matchparen",
        "netrwPlugin",
        "tarPlugin",
        "tohtml",
        "tutor",
        "zipPlugin",
        "rplugin",
        "editorconfig",
      },
    },
  },
  
  profiling = {
    loader = false,
    require = false,
  },
})

-- ════════════════════════════════════════════════════════════════════════
-- Load keymaps and autocmds after plugins
-- ════════════════════════════════════════════════════════════════════════
vim.api.nvim_create_autocmd("User", {
  pattern = "VeryLazy",
  callback = function()
    require("config.keymaps")
    require("config.autocmds")
  end,
})
