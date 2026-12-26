-- ~/.config/nvim/lua/vscode-like.lua
-- Make cursor, selecting and deleting feel like VS Code.
-- Loaded from init.lua with require("vscode-like"). Remove that line to turn it all off.
--
-- How it works: Shift+arrow keys start "Select mode" (statusline says SELECT).
-- That is Vim's VS Code-like selection: typing replaces the selected text,
-- Backspace/Delete removes it, a plain arrow key cancels it.
-- Normal Vim keys (v, V, y, d, c, ...) still work exactly as before.

local map = vim.keymap.set
local o = vim.opt

-- Cursor --------------------------------------------------------------------
-- Normal mode: block on the character the cursor is on (x deletes that one).
-- Typing (insert), selecting (visual/select) and the : command line: thin bar, like VS Code.
-- While Neovim waits for the rest of a command (after d, c, y: "O-PENDING") or in
-- replace mode (R), it becomes an underline, so you can see that it is waiting for more keys.
o.guicursor = "n:block,v-c-sm-i-ci-ve:ver25,r-cr-o:hor20,a:blinkon0"

-- Selection -----------------------------------------------------------------
o.keymodel = "startsel,stopsel"  -- Shift+arrows/Home/End start a selection, plain arrows end it
o.selectmode = "mouse,key"       -- ...and that selection is Select mode (typing replaces it)
o.selection = "exclusive"        -- selection ends AT the bar, not including the char after it
o.clipboard = "unnamedplus"      -- copy/paste use the macOS clipboard (already set in init.lua)

-- Typing over / deleting a selection must not overwrite your clipboard (VS Code
-- doesn't either). Vim stores replaced text in the clipboard, so we put the
-- old clipboard back right after. Cmd+X still cuts to the clipboard on purpose.
local saved, in_select = nil, false
vim.api.nvim_create_autocmd("ModeChanged", {
  pattern = "*:[sS\19]*",
  desc = "Remember clipboard when a Select-mode selection starts",
  callback = function()
    if not in_select then saved = vim.fn.getreginfo('"') end
    in_select = true
  end,
})
vim.api.nvim_create_autocmd("ModeChanged", {
  pattern = "*:[ni]*",
  desc = "Selection is over",
  callback = function() vim.schedule(function()
    if not vim.fn.mode():match("^[sS\19vV\22]") then in_select = false end
  end) end,
})
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Restore clipboard after typing over a selection",
  callback = function()
    local ev = vim.v.event
    if in_select and saved and ev.operator ~= "y" and ev.regname == "" then
      local info = saved
      vim.schedule(function() vim.fn.setreg('"', info) end)
    end
  end,
})

-- Make sure single printable keys typed in Select mode are typed, not run as a
-- command (mappings made for "v" also apply in Select mode).
for _, key in ipairs({ "x", "J", "K", "<", ">" }) do
  pcall(vim.keymap.del, "s", key)
end

-- Shift + Option + arrows: select word by word (Ctrl+Shift+arrow is Vim's own key for this)
map({ "n", "i", "v" }, "<M-S-Left>", "<C-S-Left>", { remap = true, desc = "Select word left" })
map({ "n", "i", "v" }, "<M-S-Right>", "<C-S-Right>", { remap = true, desc = "Select word right" })
-- Shift + Cmd + arrows: select to line start/end, file start/end
map({ "n", "i", "v" }, "<D-S-Left>", "<S-Home>", { remap = true, desc = "Select to line start" })
map({ "n", "i", "v" }, "<D-S-Right>", "<S-End>", { remap = true, desc = "Select to line end" })
map({ "n", "i", "v" }, "<D-S-Up>", "<C-S-Home>", { remap = true, desc = "Select to file start" })
map({ "n", "i", "v" }, "<D-S-Down>", "<C-S-End>", { remap = true, desc = "Select to file end" })

-- Cmd+A: select everything as a Select-mode selection (type to replace all)
map({ "n", "i", "v" }, "<D-a>", "<Esc>ggVG<C-g>", { desc = "Select all" })
-- Cmd+V, in case the terminal passes it on instead of pasting itself
map({ "n", "v" }, "<D-v>", '"+P', { desc = "Paste" })
map("i", "<D-v>", "<C-r><C-o>+", { desc = "Paste" })
map("c", "<D-v>", "<C-r>+", { desc = "Paste" })
-- Cmd+Z / Cmd+Shift+Z while something is selected
map("v", "<D-z>", "<Esc>u", { desc = "Undo" })
map("v", "<D-S-z>", "<Esc><C-r>", { desc = "Redo" })

-- Cmd+Shift+7 (= Cmd+/ on a Danish keyboard): comment/uncomment, like VS Code.
-- Uses Neovim's built-in gc/gcc. With a selection: toggles all selected lines and
-- keeps the selection. Without: toggles the current line.
-- Several spellings, because terminals report this key combination differently.
for _, key in ipairs({ "<D-S-7>", "<D-/>", "<D-S-/>" }) do
  map("v", key, "gcgv", { remap = true, desc = "Toggle comment" })
  map("n", key, "gcc", { remap = true, desc = "Toggle comment" })
  map("i", key, "<cmd>normal gcc<cr>", { desc = "Toggle comment" })
end

-- Deleting ------------------------------------------------------------------
-- Option+Backspace: delete the word before the cursor (clipboard untouched)
map("i", "<M-BS>", "<C-w>", { desc = "Delete word left" })
map("n", "<M-BS>", '"_db', { desc = "Delete word left" })
map("c", "<M-BS>", "<C-w>", { desc = "Delete word left" })
-- Option+Delete (fn+Option+Backspace): delete the word after the cursor
map("i", "<M-Del>", '<C-o>"_dw', { desc = "Delete word right" })
map("n", "<M-Del>", '"_dw', { desc = "Delete word right" })
-- Cmd+Backspace: delete to the start of the line (Ghostty sends Ctrl-u for it,
-- which already does this in insert mode; <D-BS> covers other terminals)
map("i", "<D-BS>", "<C-u>", { desc = "Delete to line start" })
map("n", "<D-BS>", '"_d0', { desc = "Delete to line start" })
-- Backspace and Delete on a selection (Select mode already does this by itself)
map("x", "<Del>", '"_d', { desc = "Delete selection" })
