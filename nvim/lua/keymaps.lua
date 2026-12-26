-- ~/.config/nvim/lua/keymaps.lua
-- All key mappings. Loaded from init.lua with require("keymaps").

local map = vim.keymap.set
map("n", "<leader>w", "<cmd>write<cr>", { desc = "Save" })
map("n", "<leader>q", "<cmd>quit<cr>", { desc = "Quit" })
map("n", "<leader>R", "<cmd>wa | restart<cr>", { desc = "Save all and restart Neovim" })
map("n", "<leader>e", "<cmd>NvimTreeToggle<cr>", { desc = "Toggle file tree" })
map("n", "<leader>E", "<cmd>NvimTreeFindFile<cr>", { desc = "Show current file in tree" })
map("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Clear search highlight" })
map("i", "jk", "<Esc>", { desc = "Leave insert mode" })   -- type jk quickly to go to normal mode

-- Move between splits with Ctrl + h/j/k/l
map("n", "<C-h>", "<C-w>h", { desc = "Go to left split" })
map("n", "<C-j>", "<C-w>j", { desc = "Go to split below" })
map("n", "<C-k>", "<C-w>k", { desc = "Go to split above" })
map("n", "<C-l>", "<C-w>l", { desc = "Go to right split" })

-- Keep selection when indenting in visual mode
map("v", "<", "<gv", { desc = "Unindent, keep selection" })
map("v", ">", ">gv", { desc = "Indent, keep selection" })
-- Tab / Shift+Tab do the same, also when you selected with the mouse or Shift+arrows
-- (there > and < would replace the text). In a snippet, Tab still jumps to the next field.
map("x", "<Tab>", ">gv", { desc = "Indent, keep selection" })
map("x", "<S-Tab>", "<gv", { desc = "Unindent, keep selection" })
map("s", "<Tab>", function()
  if vim.snippet.active({ direction = 1 }) then return "<cmd>lua vim.snippet.jump(1)<cr>" end
  return "<C-g>>gv<C-g>"
end, { expr = true, desc = "Indent, keep selection" })
map("s", "<S-Tab>", function()
  if vim.snippet.active({ direction = -1 }) then return "<cmd>lua vim.snippet.jump(-1)<cr>" end
  return "<C-g><lt>gv<C-g>"
end, { expr = true, desc = "Unindent, keep selection" })

-- Mac-style Cmd shortcuts (Cmd = <D-...>; Cmd+V is handled by Ghostty's paste)
map("v", "<D-c>", '"+y', { desc = "Copy" })                -- Cmd+C: copy selection
map("v", "<D-x>", '"+d', { desc = "Cut" })                 -- Cmd+X: cut selection
map("n", "<D-c>", '"+yy', { desc = "Copy line" })          -- Cmd+C, nothing selected: copy line
map("n", "<D-x>", '"+dd', { desc = "Cut line" })           -- Cmd+X, nothing selected: cut line
map("i", "<D-c>", '<C-o>"+yy', { desc = "Copy line" })     -- Cmd+C in insert mode: copy line
map("i", "<D-x>", '<C-o>"+dd', { desc = "Cut line" })      -- Cmd+X in insert mode: cut line
map("n", "<D-z>", "u", { desc = "Undo" })                  -- Cmd+Z: undo
map("i", "<D-z>", "<C-o>u", { desc = "Undo" })             -- Cmd+Z in insert mode
map("n", "<D-S-z>", "<C-r>", { desc = "Redo" })            -- Cmd+Shift+Z: redo
map("i", "<D-S-z>", "<C-o><C-r>", { desc = "Redo" })       -- Cmd+Shift+Z in insert mode
map({ "n", "i", "v" }, "<D-s>", "<cmd>write<cr>", { desc = "Save" })   -- Cmd+S
map({ "n", "i", "v" }, "<D-a>", "<Esc>ggVG", { desc = "Select all" })  -- Cmd+A
-- Cmd/Option + arrows. Ghostty turns these into shell shortcuts before Neovim
-- sees them, so we map what it actually sends:
--   Cmd+Right -> Ctrl-e   Cmd+Left -> Ctrl-a   Option+Right/Left -> Alt-f / Alt-b
-- (Replaces Vim's own Ctrl-a "add 1 to number" and Ctrl-e "scroll one line".)
map("i", "<C-e>", "<End>", { desc = "End of line (Cmd+Right)" })
map("i", "<C-a>", "<Home>", { desc = "Start of line (Cmd+Left)" })
map("n", "<C-e>", "$", { desc = "End of line (Cmd+Right)" })
map("n", "<C-a>", "^", { desc = "Start of line (Cmd+Left)" })
map("i", "<M-f>", "<C-o>w", { desc = "Next word (Option+Right)" })
map("i", "<M-b>", "<C-o>b", { desc = "Previous word (Option+Left)" })
map("n", "<M-f>", "w", { desc = "Next word (Option+Right)" })
map("n", "<M-b>", "b", { desc = "Previous word (Option+Left)" })

-- General editing --------------------------------------------------------
-- Move selected lines up/down with J/K in visual mode
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Keep the cursor centered when jumping half-pages or between search results
map("n", "<C-d>", "<C-d>zz", { desc = "Half-page down (centered)" })
map("n", "<C-u>", "<C-u>zz", { desc = "Half-page up (centered)" })
map("n", "n", "nzzzv", { desc = "Next match (centered)" })
map("n", "N", "Nzzzv", { desc = "Previous match (centered)" })

-- x deletes a character without overwriting your clipboard
map({ "n", "v" }, "x", '"_x', { desc = "Delete char (keep clipboard)" })
-- Backspace deletes the selection without overwriting your clipboard
map("x", "<BS>", '"_d', { desc = "Delete selection (keep clipboard)" })

-- Space Space: jump back to the previous file
map("n", "<leader><leader>", "<cmd>b#<CR>", { desc = "Previous file" })

-- Search-and-replace the word under the cursor in the whole file
map("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = "Replace word under cursor" })

-- Resize splits with Ctrl + arrow keys
map("n", "<C-Up>", "<cmd>resize +2<CR>", { desc = "Taller split" })
map("n", "<C-Down>", "<cmd>resize -2<CR>", { desc = "Shorter split" })
map("n", "<C-Left>", "<cmd>vertical resize -2<CR>", { desc = "Narrower split" })
map("n", "<C-Right>", "<cmd>vertical resize +2<CR>", { desc = "Wider split" })

-- Esc leaves terminal mode in :terminal
map("t", "<Esc>", [[<C-\><C-n>]], { desc = "Exit terminal mode" })


-- Fuzzy finder (snacks.nvim picker) ---------------------------------------
-- Inside the picker: type to filter, Ctrl-j/k or arrows to move, Enter to open,
-- Ctrl-v open in vertical split, Esc to close.
map("n", "<leader>ff", function() Snacks.picker.files() end, { desc = "Find files" })
map("n", "<leader>fg", function() Snacks.picker.grep() end, { desc = "Search text in project" })
map("n", "<leader>fw", function() Snacks.picker.grep_word() end, { desc = "Search word under cursor" })
map("n", "<leader>fb", function() Snacks.picker.buffers() end, { desc = "Open files (buffers)" })
map("n", "<leader>fr", function() Snacks.picker.recent() end, { desc = "Recent files" })
map("n", "<leader>fh", function() Snacks.picker.help() end, { desc = "Search help" })
map("n", "<leader>fk", function() My_keymaps() end, { desc = "Search my keymaps" })
map("n", "<leader>fK", function() Snacks.picker.keymaps() end, { desc = "Search ALL keymaps (raw)" })
map("n", "<leader>f/", function() Snacks.picker.lines() end, { desc = "Search in current file" })

map("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
map("n", "<leader>cf", function() vim.lsp.buf.format() end, { desc = "Format file" })
map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Show error under cursor" })

-- Rust / cargo ---------------------------------------------------------------
-- Cargo output goes to ONE panel that is reused every time.
-- Files side by side: the panel is in the bottom right corner, under the rightmost file.
-- Only one file open: the panel is a small one at the bottom.
-- Your cursor stays in the code. Ctrl-j jumps down to the output, Ctrl-k back up.
-- Space ro shows/hides the panel; q in the panel hides it.
-- In a C project (Makefile, no Cargo.toml) Space rr runs `make run` instead.
local panel_height = 10   -- lines, when only one file is open
local panel_share = 0.6   -- share of the right column, when files are side by side
local cargo_buf = nil

local function panel_win()
  if not (cargo_buf and vim.api.nvim_buf_is_valid(cargo_buf)) then return nil end
  for _, w in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
    if vim.api.nvim_win_get_buf(w) == cargo_buf then return w end
  end
end

-- The file window furthest to the right, and how many file windows there are.
-- The file tree, terminals and popups don't count.
local function rightmost_file_win()
  local best, best_col, count = nil, -1, 0
  for _, w in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
    local is_file = vim.bo[vim.api.nvim_win_get_buf(w)].buftype == ""
    if is_file and vim.api.nvim_win_get_config(w).relative == "" then
      count = count + 1
      local col = vim.api.nvim_win_get_position(w)[2]
      if col >= best_col then best, best_col = w, col end
    end
  end
  return best, count
end

local function show_panel(buf, win)               -- win: the panel window, if it is already open
  local code_win = vim.api.nvim_get_current_win()
  if not win then
    local right, count = rightmost_file_win()
    if count > 1 then
      vim.api.nvim_set_current_win(right)
      local height = math.floor(vim.api.nvim_win_get_height(right) * panel_share)
      vim.cmd("belowright " .. height .. "split")
    else
      vim.cmd("botright " .. panel_height .. "split")
    end
    win = vim.api.nvim_get_current_win()
  end
  vim.api.nvim_win_set_buf(win, buf)
  local wo = vim.wo[win]
  wo.number, wo.relativenumber, wo.signcolumn = false, false, "no"
  wo.cursorline, wo.winfixheight = false, true
  vim.api.nvim_set_current_win(code_win)          -- keep the cursor in the code
  return win
end

local function cargo(args)
  if vim.api.nvim_get_current_buf() == cargo_buf then vim.cmd("wincmd p") end
  vim.cmd("silent! wall")                          -- save all files first
  local root = vim.fs.root(0, { "Cargo.toml", "Makefile" })   -- nearest project folder
  local cmd = vim.list_extend({ "cargo" }, args)
  if root and not vim.uv.fs_stat(root .. "/Cargo.toml") then
    if args[1] ~= "run" then
      vim.notify("This is a C project: only Space rr (make run) is set up.", vim.log.levels.WARN)
      return
    end
    cmd = { "make", "run" }
  end
  if not root then
    vim.notify("No Cargo.toml or Makefile found in this project.", vim.log.levels.WARN)
    return
  end
  local old, old_win = cargo_buf, panel_win()      -- find the open panel before making new output
  cargo_buf = vim.api.nvim_create_buf(false, true)
  local win = show_panel(cargo_buf, old_win)
  if old and vim.api.nvim_buf_is_valid(old) then vim.api.nvim_buf_delete(old, { force = true }) end
  vim.api.nvim_win_call(win, function()
    vim.fn.jobstart(cmd, { term = true, cwd = root })
    pcall(vim.api.nvim_buf_set_name, cargo_buf, table.concat(cmd, " "))
    vim.cmd("normal! G")                           -- follow new output
  end)
  vim.keymap.set("n", "q", function() vim.api.nvim_win_close(0, true) end,
    { buffer = cargo_buf, desc = "Hide cargo output" })
end

local function toggle_panel()
  local win = panel_win()
  if win then
    vim.api.nvim_win_close(win, true)
  elseif cargo_buf and vim.api.nvim_buf_is_valid(cargo_buf) then
    show_panel(cargo_buf)
  else
    vim.notify("No cargo output yet. Run Space rr first.")
  end
end

map("n", "<leader>rr", function() cargo({ "run" }) end, { desc = "Run project (cargo run / make run)" })
map("n", "<leader>rt", function() cargo({ "test" }) end, { desc = "cargo test" })
map("n", "<leader>rb", function() cargo({ "build" }) end, { desc = "cargo build" })
map("n", "<leader>rc", function() cargo({ "clippy" }) end, { desc = "cargo clippy" })
map("n", "<leader>ro", toggle_panel, { desc = "Show/hide cargo output" })
-- From inside a terminal (typing mode), Ctrl-k jumps straight back to the code
map("t", "<C-k>", [[<C-\><C-n><C-w>k]], { desc = "Back to code" })

-- Markdown preview (tatum) -------------------------------------------------------
-- Space o opens the current .md file in the browser, rendered with KaTeX math.
-- The page reloads every time you save. One tatum server is started per Neovim
-- session and reused; it stops when Neovim quits.
-- Install/update tatum: cargo install --git https://github.com/elijah-potter/tatum --locked
local tatum_addr = nil
local tatum_bin = vim.fn.exepath("tatum") ~= "" and "tatum" or vim.fn.expand("~/.cargo/bin/tatum")

local function url_encode(s)
  return (s:gsub("[^%w%-%._~/]", function(c) return string.format("%%%02X", c:byte()) end))
end

local function open_in_tatum(path)
  vim.ui.open(("http://%s/?path=%s"):format(tatum_addr, url_encode(path)))
end

local function markdown_preview()
  local path = vim.api.nvim_buf_get_name(0)
  if vim.bo.filetype ~= "markdown" or path == "" then
    vim.notify("Space o only works in a saved Markdown file.", vim.log.levels.WARN)
    return
  end
  vim.cmd("silent! write")
  if tatum_addr then return open_in_tatum(path) end
  if vim.fn.executable(tatum_bin) == 0 then
    vim.notify("tatum not found. Install it with:\ncargo install --git https://github.com/elijah-potter/tatum --locked",
      vim.log.levels.ERROR)
    return
  end
  -- With --quiet, tatum prints only "address:port" once the server is listening.
  vim.fn.jobstart({ tatum_bin, "serve", "--quiet" }, {
    on_stdout = function(_, lines)
      if tatum_addr then return end
      for _, line in ipairs(lines) do
        if line:match("^%d+%.%d+%.%d+%.%d+:%d+") then
          tatum_addr = vim.trim(line)
          vim.schedule(function() open_in_tatum(path) end)
          return
        end
      end
    end,
    on_exit = function() tatum_addr = nil end,
  })
end

map("n", "<leader>o", markdown_preview, { desc = "Preview Markdown in browser (tatum)" })

-- Git (gitsigns) ---------------------------------------------------------------
map("n", "]h", function() require("gitsigns").nav_hunk("next") end, { desc = "Next git change" })
map("n", "[h", function() require("gitsigns").nav_hunk("prev") end, { desc = "Previous git change" })
map("n", "<leader>gp", function() require("gitsigns").preview_hunk() end, { desc = "Preview git change" })
map("n", "<leader>gr", function() require("gitsigns").reset_hunk() end, { desc = "Undo git change (reset hunk)" })
map("n", "<leader>gb", function() require("gitsigns").blame_line() end, { desc = "Who changed this line (blame)" })
map("n", "<leader>gg", function() require("neogit").open() end, { desc = "Neogit (stage, commit, push)" })
-- Built-in commands (cheat sheet) ---------------------------------------
-- These work in every Neovim without any mapping. Kept here as a reference.
--
-- Moving around the file
--   gg / G           top / bottom of the file
--   42G or :42       go to line 42
--   %                jump to the matching bracket
--   Ctrl-o / Ctrl-i  jump back / forward through places you've been
--   ma then 'a       set mark "a", jump back to it later
--   gi               go back to where you last typed, in insert mode
--   gv               reselect the last selection
--
-- Quick editing
--   o / O            new line below / above and start typing
--   A / I            start typing at end / start of line
--   cc or S          replace the whole line
--   C / D            change / delete to end of line
--   J                join the next line onto this one
--   >> / <<          indent / unindent line
--   ~                switch upper/lowercase of one character
--   gUiw / guiw      word to UPPERCASE / lowercase
--   gcc / gc         comment / uncomment line / selection
--   Ctrl-n (insert)  complete from words in open files
--
-- Moving within a line / sentence
--   w / b / e        next word start / previous word start / word end
--   W / B / E        same, but a "word" is anything between spaces
--   3w               counts repeat any motion (3 words forward)
--   f<char> / F<char> jump to next / previous <char> on the line
--   t<char> / T<char> jump to just before / after <char>
--   ; / ,            repeat the last f/t jump forward / backward
--   0 / ^ / $        line start / first non-blank / line end
--   ( / )            previous / next sentence
--   { / }            previous / next paragraph (blank line)
--   /word Enter      search forward; n / N for next / previous match
--   *                search for the word under the cursor
--
-- Text objects (use after c, d, y or v;  i = inside, a = around)
--   ciw              change the word under the cursor
--   ci" / ci'        change inside quotes
--   di( / da(        delete inside / including the parentheses
--   yi{              copy inside braces
--   vap              select the whole paragraph
--   cit              change inside an HTML tag
--   Combine with motions too: dw, ct, (change up to comma), y$, df)
--
-- Repeat and undo
--   .                repeat the last change
--   u / Ctrl-r       undo / redo
--
-- Deleting vs cutting (see the x mapping above)
--   x                delete character, clipboard untouched
--   d{motion} / dd   cut to clipboard (dw word, dd line)
--   "_d{motion}      delete anything without touching the clipboard
--   Backspace (visual) delete selection, clipboard untouched (custom, above)
--   P (visual)       paste over selection, keep clipboard
--
-- Visual block (edit many lines at once)
--   Ctrl-v           select a column, then I<text>Esc inserts on every line
--                    (A<text>Esc appends instead)
--
-- Find and replace
--   :%s/old/new/g    replace all in file
--   :%s/old/new/gc   same, ask before each one
--   :g/pattern/d     delete every line containing pattern
--   <leader>s        (custom, above) replace word under cursor
--
-- Macros
--   qa ... q         record keys into register a
--   @a / 10@a / @@   play once / 10 times / repeat last macro
--
-- Files, buffers and windows
--   :e file          open a file (Tab completes)
--   :ls  then :b 3   list open files, switch to number 3
--   ]b / [b          next / previous open file
--   :vs / :sp        split side by side / top and bottom
--   Ctrl-w o         close all other splits
--   ]<Space> / [<Space>  add blank line below / above
--
-- Mouse (custom)
--   drag-select to the top/bottom edge and hold: the window scrolls (lua/autoscroll.lua)
--
-- Learn more: :Tutor (interactive lesson), :h <command> (e.g. :h ciw)




-- LSP (code intelligence) --------------------------------------------------
-- Built in once a language server runs (no mapping needed):
--   K              show documentation for the word under the cursor
--   grn            rename everywhere          gra   code actions (quick fixes)
--   grr            find references           gri   go to implementation
--   gO             list symbols in file      Ctrl-] go to definition
--   [d / ]d        previous / next error     Ctrl-w d  show error under cursor
--   Ctrl-s (insert) show function parameters
-- Completion menu (blink.cmp): Tab accept, Ctrl-n/p or arrows move,
--   Ctrl-Space open, Ctrl-e close

