-- ╔══════════════════════════════════════════════════════════════════════════╗
-- ║                              KEYMAPS                                      ║
-- ║                     Pro-level productivity bindings                       ║
-- ╚══════════════════════════════════════════════════════════════════════════╝

local map = vim.keymap.set

-- ══════════════════════════════════════════════════════════════════════════
-- General
-- ══════════════════════════════════════════════════════════════════════════

-- Better escape
map("i", "jk", "<Esc>", { desc = "Escape insert mode" })
map("i", "jj", "<Esc>", { desc = "Escape insert mode" })

-- Save and quit
map("n", "<leader>w", "<cmd>w<cr>", { desc = "Save file" })
map("n", "<leader>q", "<cmd>q<cr>", { desc = "Quit" })
map("n", "<leader>Q", "<cmd>qa!<cr>", { desc = "Quit all without saving" })

-- Clear search highlight
map("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Clear search highlight" })

-- ══════════════════════════════════════════════════════════════════════════
-- Navigation
-- ══════════════════════════════════════════════════════════════════════════

-- Better window navigation
map("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Go to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Go to upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })

-- Resize windows
map("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase window height" })
map("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease window height" })
map("n", "<C-Left>", "<cmd>vertical resize -2<cr>", { desc = "Decrease window width" })
map("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase window width" })

-- Buffer navigation
map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Prev buffer" })
map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next buffer" })
map("n", "<leader>bd", "<cmd>bdelete<cr>", { desc = "Delete buffer" })
map("n", "<leader>bD", "<cmd>%bdelete<cr>", { desc = "Delete all buffers" })

-- Center screen after jump
map("n", "<C-d>", "<C-d>zz", { desc = "Scroll down and center" })
map("n", "<C-u>", "<C-u>zz", { desc = "Scroll up and center" })
map("n", "n", "nzzzv", { desc = "Next search result and center" })
map("n", "N", "Nzzzv", { desc = "Prev search result and center" })

-- ══════════════════════════════════════════════════════════════════════════
-- Editing
-- ══════════════════════════════════════════════════════════════════════════

-- Move lines
map("n", "<A-j>", "<cmd>m .+1<cr>==", { desc = "Move line down" })
map("n", "<A-k>", "<cmd>m .-2<cr>==", { desc = "Move line up" })
map("v", "<A-j>", ":m '>+1<cr>gv=gv", { desc = "Move selection down" })
map("v", "<A-k>", ":m '<-2<cr>gv=gv", { desc = "Move selection up" })

-- Better indenting
map("v", "<", "<gv", { desc = "Indent left and reselect" })
map("v", ">", ">gv", { desc = "Indent right and reselect" })

-- Don't yank on delete/paste
map({ "n", "v" }, "<leader>d", '"_d', { desc = "Delete without yank" })
map("x", "<leader>p", '"_dP', { desc = "Paste without yank" })

-- Duplicate line
map("n", "<leader>j", "<cmd>t.<cr>", { desc = "Duplicate line below" })

-- Select all
map("n", "<C-a>", "gg<S-v>G", { desc = "Select all" })

-- ══════════════════════════════════════════════════════════════════════════
-- LSP
-- ══════════════════════════════════════════════════════════════════════════

map("n", "gd", "<cmd>Telescope lsp_definitions<cr>", { desc = "Go to definition" })
map("n", "gr", "<cmd>Telescope lsp_references<cr>", { desc = "Go to references" })
map("n", "gi", "<cmd>Telescope lsp_implementations<cr>", { desc = "Go to implementation" })
map("n", "gt", "<cmd>Telescope lsp_type_definitions<cr>", { desc = "Go to type definition" })
map("n", "K", vim.lsp.buf.hover, { desc = "Hover documentation" })
map("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code action" })
map("n", "<leader>rn", vim.lsp.buf.rename, { desc = "Rename symbol" })
map("n", "<leader>cf", vim.lsp.buf.format, { desc = "Format document" })
map("n", "[d", vim.diagnostic.goto_prev, { desc = "Prev diagnostic" })
map("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })
map("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show diagnostic" })

-- ══════════════════════════════════════════════════════════════════════════
-- Telescope (Quick Access)
-- ══════════════════════════════════════════════════════════════════════════

map("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "Find files" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", { desc = "Live grep" })
map("n", "<leader>fb", "<cmd>Telescope buffers<cr>", { desc = "Find buffers" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<cr>", { desc = "Help tags" })
map("n", "<leader>fr", "<cmd>Telescope oldfiles<cr>", { desc = "Recent files" })
map("n", "<leader>fs", "<cmd>Telescope lsp_document_symbols<cr>", { desc = "Document symbols" })
map("n", "<leader>fw", "<cmd>Telescope grep_string<cr>", { desc = "Find word under cursor" })

-- ══════════════════════════════════════════════════════════════════════════
-- Harpoon
-- ══════════════════════════════════════════════════════════════════════════

map("n", "<leader>a", function()
  require("harpoon"):list():add()
end, { desc = "Harpoon add file" })

map("n", "<leader>h", function()
  local harpoon = require("harpoon")
  harpoon.ui:toggle_quick_menu(harpoon:list())
end, { desc = "Harpoon menu" })

map("n", "<leader>1", function()
  require("harpoon"):list():select(1)
end, { desc = "Harpoon file 1" })

map("n", "<leader>2", function()
  require("harpoon"):list():select(2)
end, { desc = "Harpoon file 2" })

map("n", "<leader>3", function()
  require("harpoon"):list():select(3)
end, { desc = "Harpoon file 3" })

map("n", "<leader>4", function()
  require("harpoon"):list():select(4)
end, { desc = "Harpoon file 4" })

-- Previous and next in harpoon list
map("n", "<C-S-P>", function()
  require("harpoon"):list():prev()
end, { desc = "Harpoon prev" })

map("n", "<C-S-N>", function()
  require("harpoon"):list():next()
end, { desc = "Harpoon next" })

-- ══════════════════════════════════════════════════════════════════════════
-- Git
-- ══════════════════════════════════════════════════════════════════════════

map("n", "<leader>gg", "<cmd>LazyGit<cr>", { desc = "LazyGit" })
map("n", "<leader>gf", "<cmd>Telescope git_files<cr>", { desc = "Git files" })
map("n", "<leader>gc", "<cmd>Telescope git_commits<cr>", { desc = "Git commits" })
map("n", "<leader>gb", "<cmd>Telescope git_branches<cr>", { desc = "Git branches" })
map("n", "<leader>gs", "<cmd>Telescope git_status<cr>", { desc = "Git status" })

-- ══════════════════════════════════════════════════════════════════════════
-- Terminal
-- ══════════════════════════════════════════════════════════════════════════

map("n", "<leader>tt", "<cmd>ToggleTerm<cr>", { desc = "Toggle terminal" })
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })
