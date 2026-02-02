-- ╔══════════════════════════════════════════════════════════════════════════╗
-- ║                           EDITOR OPTIONS                                  ║
-- ║                  Pro-level settings with transparency                     ║
-- ╚══════════════════════════════════════════════════════════════════════════╝

local opt = vim.opt
local g = vim.g

-- ══════════════════════════════════════════════════════════════════════════
-- UI & Appearance
-- ══════════════════════════════════════════════════════════════════════════
opt.termguicolors = true          -- True color support
opt.number = true                 -- Line numbers
opt.relativenumber = true         -- Relative line numbers
opt.cursorline = true             -- Highlight current line
opt.signcolumn = "yes"            -- Always show sign column
opt.showmode = false              -- Don't show mode (shown in statusline)
opt.laststatus = 3                -- Global statusline
opt.cmdheight = 1                 -- Command line height
opt.pumheight = 10                -- Popup menu height
opt.pumblend = 10                 -- Popup menu transparency
opt.winblend = 10                 -- Floating window transparency
opt.scrolloff = 8                 -- Lines of context
opt.sidescrolloff = 8             -- Columns of context

-- ══════════════════════════════════════════════════════════════════════════
-- Editing Experience
-- ══════════════════════════════════════════════════════════════════════════
opt.expandtab = true              -- Use spaces instead of tabs
opt.shiftwidth = 2                -- Indent size
opt.tabstop = 2                   -- Tab size
opt.softtabstop = 2               -- Tab size in insert mode
opt.smartindent = true            -- Smart auto-indenting
opt.wrap = false                  -- Don't wrap lines
opt.linebreak = true              -- Wrap at word boundaries
opt.breakindent = true            -- Indent wrapped lines
opt.virtualedit = "block"         -- Virtual editing in visual block mode

-- ══════════════════════════════════════════════════════════════════════════
-- Search & Navigation
-- ══════════════════════════════════════════════════════════════════════════
opt.ignorecase = true             -- Ignore case in search
opt.smartcase = true              -- Override ignorecase if uppercase used
opt.hlsearch = true               -- Highlight search results
opt.incsearch = true              -- Incremental search
opt.grepformat = "%f:%l:%c:%m"    -- Grep output format
opt.grepprg = "rg --vimgrep"      -- Use ripgrep for grep

-- ══════════════════════════════════════════════════════════════════════════
-- File Handling
-- ══════════════════════════════════════════════════════════════════════════
opt.undofile = true               -- Persistent undo
opt.undolevels = 10000            -- Maximum undo levels
opt.backup = false                -- No backup files
opt.writebackup = false           -- No backup before overwriting
opt.swapfile = false              -- No swap files
opt.autowrite = true              -- Auto save before commands like :next
opt.autoread = true               -- Auto read when file changes

-- ══════════════════════════════════════════════════════════════════════════
-- Splits & Windows
-- ══════════════════════════════════════════════════════════════════════════
opt.splitbelow = true             -- Horizontal splits below
opt.splitright = true             -- Vertical splits right
opt.splitkeep = "screen"          -- Keep text on same screen line

-- ══════════════════════════════════════════════════════════════════════════
-- Performance
-- ══════════════════════════════════════════════════════════════════════════
opt.updatetime = 200              -- Faster CursorHold
opt.timeoutlen = 300              -- Faster key sequence timeout
opt.redrawtime = 1500             -- Time for redrawing
opt.lazyredraw = false            -- Don't redraw while executing macros

-- ══════════════════════════════════════════════════════════════════════════
-- Completion
-- ══════════════════════════════════════════════════════════════════════════
opt.completeopt = "menu,menuone,noselect"
opt.wildmode = "longest:full,full"
opt.wildoptions = "pum"           -- Popup menu for wildmenu

-- ══════════════════════════════════════════════════════════════════════════
-- Folding
-- ══════════════════════════════════════════════════════════════════════════
opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opt.foldlevel = 99                -- Start with all folds open
opt.foldlevelstart = 99
opt.foldenable = true

-- ══════════════════════════════════════════════════════════════════════════
-- Misc
-- ══════════════════════════════════════════════════════════════════════════
opt.clipboard = "unnamedplus"     -- System clipboard
opt.conceallevel = 2              -- Hide markup in markdown
opt.confirm = true                -- Confirm before closing unsaved
opt.fillchars = {
  eob = " ",
  diff = "/",
}
opt.formatoptions = "jcroqlnt"    -- tcqj
opt.list = true                   -- Show invisible characters
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
opt.mouse = "a"                   -- Enable mouse
opt.sessionoptions = { "buffers", "curdir", "tabpages", "winsize", "help", "globals", "skiprtp", "folds" }
opt.shortmess:append({ W = true, I = true, c = true, C = true })
opt.spelllang = { "en" }

-- ══════════════════════════════════════════════════════════════════════════
-- Leader Key
-- ══════════════════════════════════════════════════════════════════════════
g.mapleader = " "
g.maplocalleader = "\\"

-- ══════════════════════════════════════════════════════════════════════════
-- File Type Detection
-- ══════════════════════════════════════════════════════════════════════════
vim.filetype.add({
  extension = {
    sol = "solidity",
  },
  pattern = {
    ["%.env.*"] = "sh",
  },
})
