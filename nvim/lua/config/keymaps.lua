local map = vim.keymap.set

vim.opt.clipboard = "unnamedplus"
vim.opt.mouse = "a"
vim.opt.selectmode = { "mouse", "key" }
vim.opt.keymodel = { "startsel", "stopsel" }

local function paste_from_clipboard()
	vim.api.nvim_paste(vim.fn.getreg("+"), true, -1)
end

local function find_files()
	if package.loaded.snacks and Snacks and Snacks.picker then
		Snacks.picker.files()
		return
	end

	local ok, telescope = pcall(require, "telescope.builtin")
	if ok then
		telescope.find_files()
	else
		vim.cmd("edit .")
	end
end

local function document_symbols()
	if package.loaded.snacks and Snacks and Snacks.picker then
		Snacks.picker.lsp_symbols({ filter = LazyVim.config.kind_filter })
		return
	end

	local ok, telescope = pcall(require, "telescope.builtin")
	if ok then
		telescope.lsp_document_symbols()
	else
		vim.notify("No document symbol picker available", vim.log.levels.WARN)
	end
end

local function git_status()
	if package.loaded.snacks and Snacks and Snacks.picker then
		Snacks.picker.git_status()
	else
		vim.cmd("Git")
	end
end

local function git_diff()
	if package.loaded.snacks and Snacks and Snacks.picker then
		Snacks.picker.git_diff()
	else
		vim.cmd("Gitsigns diffthis")
	end
end

local function lazygit()
	Snacks.lazygit({ cwd = LazyVim.root.git() })
end

local function git_blame_line()
	require("gitsigns").blame_line({ full = true })
end

local function terminal_root()
	Snacks.terminal.focus(nil, { cwd = LazyVim.root() })
end

local function terminal_hide()
	if vim.bo.filetype == "snacks_terminal" then
		vim.cmd("close")
	else
		Snacks.terminal.focus(nil, { cwd = LazyVim.root() })
	end
end

local opts = { silent = true }

map("i", "jk", "<Esc>", opts)
map("t", "jk", "<C-\\><C-n>", opts)
map("n", "i", function()
	return vim.fn.col(".") >= vim.fn.col("$") - 1 and "a" or "i"
end, { expr = true, desc = "Insert, append at end of line" })
map({ "n", "x" }, "lg", "^", { desc = "First non-space character", silent = true })
map({ "n", "x" }, "gl", "g_", { desc = "Last non-space character", silent = true })

map({ "n", "i" }, "<D-z>", "<cmd>undo<cr>", opts)
map({ "n", "i" }, "<Esc>[122;9u", "<cmd>undo<cr>", opts)

map({ "n", "i" }, "<D-Z>", "<cmd>redo<cr>", opts)
map({ "n", "i" }, "<Esc>[90;10u", "<cmd>redo<cr>", opts)

map("n", "<D-a>", "ggVG", opts)
map("i", "<D-a>", "<Esc>ggVG", opts)
map("n", "<Esc>[97;9u", "ggVG", opts)
map("i", "<Esc>[97;9u", "<Esc>ggVG", opts)
map("i", "<D-Left>", "<C-o>0", opts)
map("i", "<D-Right>", "<C-o>A", opts)
map("i", "<Esc>[1;9D", "<C-o>0", opts)
map("i", "<Esc>[1;9C", "<C-o>A", opts)

map("x", "<D-c>", '"+y', opts)
map("s", "<D-c>", '<C-o>"+y', opts)
map("x", "<Esc>[99;9u", '"+y', opts)
map("s", "<Esc>[99;9u", '<C-o>"+y', opts)

map({ "n", "i", "c" }, "<D-v>", paste_from_clipboard, opts)
map({ "n", "i", "c" }, "<Esc>[118;9u", paste_from_clipboard, opts)
map("x", "<D-v>", '"_d"+P', opts)
map("x", "<Esc>[118;9u", '"_d"+P', opts)

map("x", "<D-x>", '"+d', opts)
map("s", "<D-x>", '<C-o>"+d', opts)
map("x", "<Esc>[120;9u", '"+d', opts)
map("s", "<Esc>[120;9u", '<C-o>"+d', opts)

map("n", "<D-/>", "gcc", { desc = "Toggle comment", remap = true, silent = true })
map("x", "<D-/>", "gc", { desc = "Toggle comment", remap = true, silent = true })
map("s", "<D-/>", "<C-g>gc", { desc = "Toggle comment", remap = true, silent = true })
map("n", "<Esc>[55;10u", "gcc", { desc = "Toggle comment", remap = true, silent = true })
map("x", "<Esc>[55;10u", "gc", { desc = "Toggle comment", remap = true, silent = true })
map("s", "<Esc>[55;10u", "<C-g>gc", { desc = "Toggle comment", remap = true, silent = true })

map("x", "<BS>", '"_d', opts)
map("x", "<Del>", '"_d', opts)
map("x", "<C-h>", '"_d', opts)
map("x", "i", '"_c', { desc = "Replace selection", silent = true })
map("x", "ib", "ib", { remap = true, desc = "Inside parentheses" })
map("x", "i)", "i)", { remap = true, desc = "Inside parentheses" })
map("x", "i(", "i(", { remap = true, desc = "Inside parentheses" })
map("x", "iB", "iB", { remap = true, desc = "Inside braces" })
map("x", "i}", "i}", { remap = true, desc = "Inside braces" })
map("x", "i{", "i{", { remap = true, desc = "Inside braces" })
map("x", "iw", "iw", { remap = true, desc = "Inside word" })
map("x", 'i"', 'i"', { remap = true, desc = "Inside quotes" })
map("x", "i'", "i'", { remap = true, desc = "Inside quotes" })
map("x", "i`", "i`", { remap = true, desc = "Inside quotes" })
map("s", "<BS>", '<C-o>"_c', opts)
map("s", "<Del>", '<C-o>"_c', opts)
map("s", "<C-h>", '<C-o>"_c', opts)
map("s", "i", '<C-o>"_c', { desc = "Replace selection", silent = true })

map({ "n", "i" }, "<D-s>", "<cmd>write<cr>", opts)
map({ "n", "i" }, "<Esc>[115;9u", "<cmd>write<cr>", opts)
map({ "n", "i" }, "<D-.>", vim.lsp.buf.code_action, { desc = "Code action", silent = true })
map({ "n", "i" }, "<Esc>[46;9u", vim.lsp.buf.code_action, { desc = "Code action", silent = true })
map("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code action", silent = true })
map({ "n", "i" }, "<C-k>", vim.lsp.buf.signature_help, { desc = "Signature help", silent = true })
map({ "n", "i", "t" }, "<D-j>", terminal_root, { desc = "Toggle terminal", silent = true })
map({ "n", "i", "t" }, "<Esc>[106;9u", terminal_root, { desc = "Toggle terminal", silent = true })
map({ "n", "i" }, "<Esc>[112;9u", find_files, opts)
map("n", "<leader>fd", find_files, { desc = "Find files", silent = true })
map("n", "<leader>ds", document_symbols, { desc = "Document symbols", silent = true })

map("n", "<leader>gg", lazygit, { desc = "Lazygit", silent = true })
map("n", "<leader>gs", git_status, { desc = "Git status", silent = true })
map("n", "<leader>gd", git_diff, { desc = "Git diff", silent = true })
map("n", "<leader>gb", git_blame_line, { desc = "Git blame line", silent = true })
map("n", "]g", function()
	require("gitsigns").next_hunk()
end, { desc = "Next git change", silent = true })
map("n", "[g", function()
	require("gitsigns").prev_hunk()
end, { desc = "Previous git change", silent = true })

map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Previous buffer", silent = true })
map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next buffer", silent = true })
map("n", "<leader>bd", "<cmd>bdelete<cr>", { desc = "Close buffer", silent = true })

map("n", "<leader>tt", terminal_root, { desc = "Terminal", silent = true })
map("n", "<leader>tc", terminal_hide, { desc = "Close terminal", silent = true })

map("n", "<leader>wh", "<cmd>wincmd h<cr>", { desc = "Go to left window", silent = true })
map("n", "<leader>wj", "<cmd>wincmd j<cr>", { desc = "Go to lower window", silent = true })
map("n", "<leader>wk", "<cmd>wincmd k<cr>", { desc = "Go to upper window", silent = true })
map("n", "<leader>wl", "<cmd>wincmd l<cr>", { desc = "Go to right window", silent = true })

map("n", "<leader>sh", "<cmd>split<cr>", { desc = "Split horizontally", silent = true })
map("n", "<leader>sv", "<cmd>vsplit<cr>", { desc = "Split vertically", silent = true })
map("n", "<leader>sx", "<cmd>close<cr>", { desc = "Close split", silent = true })
map("n", "<leader>so", "<cmd>only<cr>", { desc = "Keep only this split", silent = true })
