-- ╔══════════════════════════════════════════════════════════════════════════╗
-- ║                            AUTOCOMMANDS                                   ║
-- ║                    Autosave, highlights, and automation                   ║
-- ╚══════════════════════════════════════════════════════════════════════════╝

local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

-- ══════════════════════════════════════════════════════════════════════════
-- Autosave (with debounce)
-- ══════════════════════════════════════════════════════════════════════════

local autosave_group = augroup("AutoSave", { clear = true })
local autosave_timer = nil

local function autosave()
  -- Cancel any existing timer
  if autosave_timer then
    vim.fn.timer_stop(autosave_timer)
  end
  
  -- Start new timer (1 second delay)
  autosave_timer = vim.fn.timer_start(1000, function()
    -- Only save if buffer is modified and is a real file
    if vim.bo.modified and vim.bo.buftype == "" and vim.fn.expand("%") ~= "" then
      vim.cmd("silent! write")
      -- Optional: show save notification
      -- vim.notify("Auto-saved", vim.log.levels.INFO, { title = "AutoSave" })
    end
  end)
end

autocmd({ "InsertLeave", "TextChanged" }, {
  group = autosave_group,
  pattern = "*",
  callback = autosave,
  desc = "Autosave buffer after changes",
})

-- ══════════════════════════════════════════════════════════════════════════
-- Highlight on Yank
-- ══════════════════════════════════════════════════════════════════════════

autocmd("TextYankPost", {
  group = augroup("HighlightYank", { clear = true }),
  callback = function()
    vim.highlight.on_yank({ higroup = "IncSearch", timeout = 200 })
  end,
  desc = "Highlight yanked text",
})

-- ══════════════════════════════════════════════════════════════════════════
-- Restore Cursor Position
-- ══════════════════════════════════════════════════════════════════════════

autocmd("BufReadPost", {
  group = augroup("RestoreCursor", { clear = true }),
  callback = function()
    local mark = vim.api.nvim_buf_get_mark(0, '"')
    local lcount = vim.api.nvim_buf_line_count(0)
    if mark[1] > 0 and mark[1] <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
  desc = "Restore cursor to last position",
})

-- ══════════════════════════════════════════════════════════════════════════
-- Close Certain Buffers with q
-- ══════════════════════════════════════════════════════════════════════════

autocmd("FileType", {
  group = augroup("CloseWithQ", { clear = true }),
  pattern = {
    "help",
    "lspinfo",
    "man",
    "notify",
    "qf",
    "query",
    "checkhealth",
    "startuptime",
    "tsplayground",
    "neotest-output",
    "neotest-output-panel",
    "neotest-summary",
  },
  callback = function(event)
    vim.bo[event.buf].buflisted = false
    vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = event.buf, silent = true })
  end,
  desc = "Close special buffers with q",
})

-- ══════════════════════════════════════════════════════════════════════════
-- Auto-resize Splits
-- ══════════════════════════════════════════════════════════════════════════

autocmd("VimResized", {
  group = augroup("ResizeSplits", { clear = true }),
  callback = function()
    local current_tab = vim.fn.tabpagenr()
    vim.cmd("tabdo wincmd =")
    vim.cmd("tabnext " .. current_tab)
  end,
  desc = "Resize splits on window resize",
})

-- ══════════════════════════════════════════════════════════════════════════
-- Check for External File Changes
-- ══════════════════════════════════════════════════════════════════════════

autocmd({ "FocusGained", "TermClose", "TermLeave" }, {
  group = augroup("CheckFileChanged", { clear = true }),
  callback = function()
    if vim.o.buftype ~= "nofile" then
      vim.cmd("checktime")
    end
  end,
  desc = "Check if file changed outside of Neovim",
})

-- ══════════════════════════════════════════════════════════════════════════
-- Disable Line Numbers in Terminal
-- ══════════════════════════════════════════════════════════════════════════

autocmd("TermOpen", {
  group = augroup("TerminalSettings", { clear = true }),
  callback = function()
    vim.opt_local.number = false
    vim.opt_local.relativenumber = false
    vim.opt_local.signcolumn = "no"
  end,
  desc = "Disable line numbers in terminal",
})

-- ══════════════════════════════════════════════════════════════════════════
-- Auto-create Parent Directories
-- ══════════════════════════════════════════════════════════════════════════

autocmd("BufWritePre", {
  group = augroup("AutoCreateDir", { clear = true }),
  callback = function(event)
    if event.match:match("^%w%w+://") then
      return
    end
    local file = vim.loop.fs_realpath(event.match) or event.match
    vim.fn.mkdir(vim.fn.fnamemodify(file, ":p:h"), "p")
  end,
  desc = "Auto-create parent directories when saving",
})

-- ══════════════════════════════════════════════════════════════════════════
-- Large File Performance
-- ══════════════════════════════════════════════════════════════════════════

autocmd("BufReadPre", {
  group = augroup("LargeFile", { clear = true }),
  callback = function(event)
    local file = event.match
    local size = vim.fn.getfsize(file)
    if size > 1024 * 1024 then -- 1MB
      vim.opt_local.swapfile = false
      vim.opt_local.foldmethod = "manual"
      vim.opt_local.undolevels = -1
      vim.opt_local.undoreload = 0
      vim.opt_local.list = false
      vim.b.large_file = true
    end
  end,
  desc = "Optimize performance for large files",
})

-- ══════════════════════════════════════════════════════════════════════════
-- Spell Check for Certain File Types
-- ══════════════════════════════════════════════════════════════════════════

autocmd("FileType", {
  group = augroup("SpellCheck", { clear = true }),
  pattern = { "gitcommit", "markdown", "text" },
  callback = function()
    vim.opt_local.spell = true
  end,
  desc = "Enable spell check for markdown/text files",
})
