local map = vim.keymap.set
local opts = { silent = true }
local macos = {
  undo = "<F13>",
  redo = "<F14>",
  save = "<F19>",
  copy = "<F15>",
  paste = "<F16>",
  line_start = "<F17>",
  line_end = "<F18>",
  terminal = "<F20>",
  select_left = "<S-Left>",
  select_right = "<S-Right>",
  select_up = "<S-Up>",
  select_down = "<S-Down>",
  select_all = "<C-a>",
}

map("n", "<leader>w", "<cmd>write<cr>", { desc = "Save file" })
map({ "n", "i" }, macos.save, "<cmd>write<cr>", { desc = "Save file" })
map({ "n", "i" }, "<D-s>", "<cmd>write<cr>", { desc = "Save file" })
map("n", "<leader>q", "<cmd>quit<cr>", { desc = "Quit window" })
map("n", "<leader>x", "<cmd>bdelete<cr>", { desc = "Close buffer" })
map("n", "<esc>", "<cmd>nohlsearch<cr>", { desc = "Clear search" })

map("n", "<leader>e", "<cmd>NvimTreeToggle<cr>", { desc = "Toggle file tree" })
map("n", "<leader>o", "<cmd>Oil<cr>", { desc = "Open Oil file browser" })
map("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "Find files" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", { desc = "Search text" })
map("n", "<leader>fb", "<cmd>Telescope buffers<cr>", { desc = "Find buffers" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<cr>", { desc = "Find help" })

map("n", "<c-h>", "<c-w>h", opts)
map("n", "<c-j>", "<c-w>j", opts)
map("n", "<c-k>", "<c-w>k", opts)
map("n", "<c-l>", "<c-w>l", opts)

map("n", "<leader>sv", "<cmd>vsplit<cr>", { desc = "Split vertical" })
map("n", "<leader>sh", "<cmd>split<cr>", { desc = "Split horizontal" })

map("v", "<", "<gv", opts)
map("v", ">", ">gv", opts)
map("v", "i", "<esc>i", { desc = "Enter insert mode" })
map("v", "a", "<esc>a", { desc = "Enter insert mode after cursor" })
map({ "x", "s" }, "<bs>", '"_d', { desc = "Delete selection" })
map({ "x", "s" }, "<c-h>", '"_d', { desc = "Delete selection" })
map({ "x", "s" }, "<del>", '"_d', { desc = "Delete selection" })

-- Ghostty maps Command shortcuts to these escape sequences.
-- This gives Neovim normal macOS-style editing shortcuts in terminal mode.
map("n", macos.undo, "u", { desc = "Undo" })
map("i", macos.undo, "<c-o>u", { desc = "Undo" })

map("n", macos.redo, "<c-r>", { desc = "Redo" })
map("i", macos.redo, "<c-o><c-r>", { desc = "Redo" })

map("n", macos.copy, '"+yy', { desc = "Copy line" })
map("v", macos.copy, '"+y', { desc = "Copy selection" })
map("i", macos.copy, '<c-o>"+yy', { desc = "Copy line" })

map("n", macos.paste, '"+p', { desc = "Paste" })
map("v", macos.paste, '"+p', { desc = "Paste over selection" })
map("i", macos.paste, '<c-r>+', { desc = "Paste" })

map("n", macos.line_start, "0", { desc = "Go to start of line" })
map("i", macos.line_start, "<home>", { desc = "Go to start of line" })

map("n", macos.line_end, "$", { desc = "Go to end of line" })
map("i", macos.line_end, "<end>", { desc = "Go to end of line" })

map("n", macos.select_left, "v<left>", { desc = "Select left" })
map("i", macos.select_left, "<esc>v<left>", { desc = "Select left" })
map("v", macos.select_left, "<left>", { desc = "Select left" })

map("n", macos.select_right, "v<right>", { desc = "Select right" })
map("i", macos.select_right, "<esc>v<right>", { desc = "Select right" })
map("v", macos.select_right, "<right>", { desc = "Select right" })

map("n", macos.select_up, "v<up>", { desc = "Select up" })
map("i", macos.select_up, "<esc>v<up>", { desc = "Select up" })
map("v", macos.select_up, "<up>", { desc = "Select up" })

map("n", macos.select_down, "v<down>", { desc = "Select down" })
map("i", macos.select_down, "<esc>v<down>", { desc = "Select down" })
map("v", macos.select_down, "<down>", { desc = "Select down" })

map("n", macos.select_all, "ggVG", { desc = "Select all" })
map("i", macos.select_all, "<esc>ggVG", { desc = "Select all" })
map("v", macos.select_all, "<esc>ggVG", { desc = "Select all" })

map("t", "<esc><esc>", [[<c-\><c-n>]], { desc = "Exit terminal mode" })
map({ "n", "i", "t" }, macos.terminal, function()
  require("core.terminal").toggle()
end, { desc = "Toggle terminal" })
map({ "n", "i", "t" }, "<D-j>", function()
  require("core.terminal").toggle()
end, { desc = "Toggle terminal" })
map("n", "<leader>tt", function()
  require("core.terminal").toggle()
end, { desc = "Toggle terminal" })


vim.keymap.set("n", "<leader>l", "$", { desc = "Go to end of line" })
