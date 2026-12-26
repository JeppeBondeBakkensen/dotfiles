-- ~/.config/nvim/init.lua
-- A from-scratch config: no plugins. Options here, keymaps in lua/keymaps.lua.

-- Turn off the built-in file browser (netrw); nvim-tree replaces it
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- Leader key (must be set before any <leader> mappings)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Options --------------------------------------------------------------
local o = vim.opt               -- shortcut so we can write o.x instead of vim.opt.x
o.number = true                 -- show line numbers
o.relativenumber = true         -- numbers relative to cursor (for 5j, 3k)
o.mouse = "a"                   -- enable the mouse in all modes
o.clipboard = "unnamedplus"     -- yank/paste uses the macOS clipboard
o.ignorecase = true             -- search ignores upper/lower case...
o.smartcase = true              -- ...unless the search has a capital letter
o.tabstop = 4                   -- a tab character is shown as 4 spaces wide
o.shiftwidth = 4                -- indent with >>, << and auto-indent by 4
o.expandtab = true              -- pressing Tab inserts spaces, not a tab
o.smartindent = true            -- auto-indent new lines after { and similar
o.wrap = false                  -- long lines run off-screen instead of wrapping
o.scrolloff = 8                 -- keep 8 lines visible above/below the cursor
o.signcolumn = "yes"            -- always show the left gutter (no text jumping)
o.cursorline = true             -- highlight the line the cursor is on
o.termguicolors = true          -- use full 24-bit colors in the terminal
o.splitright = true             -- :vsplit opens the new window on the right
o.splitbelow = true             -- :split opens the new window below
o.undofile = true               -- keep undo history after closing a file
o.updatetime = 250              -- ms of idle before CursorHold events fire

require("plugins")              -- plugins + colorscheme, see lua/plugins.lua

-- Keymaps live in lua/keymaps.lua -----------------------------------
require("keymaps")
require("vscode-like")          -- VS Code-style cursor, Shift+arrow selecting, deleting (lua/vscode-like.lua)
require("autoscroll")           -- window scrolls when you drag-select past the edge

-- Autocommands ---------------------------------------------------------
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Briefly highlight yanked text",
  callback = function() vim.hl.on_yank() end,
})

vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold" }, {
  desc = "Reload files changed outside Neovim (so old copies don't overwrite them)",
  command = "silent! checktime",
})
