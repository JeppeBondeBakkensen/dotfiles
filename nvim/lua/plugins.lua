-- ~/.config/nvim/lua/plugins.lua
-- Plugins, installed with Neovim's built-in plugin manager (vim.pack).
-- Update all plugins:  :lua vim.pack.update()

-- Colorscheme: Tokyo Night (storm) — same theme as Ghostty
vim.pack.add({ "https://github.com/folke/tokyonight.nvim" })
require("tokyonight").setup({ style = "storm" })
vim.cmd.colorscheme("tokyonight-storm")

-- File tree sidebar (like VS Code): Space e toggles it, Space E shows current file
vim.pack.add({
  "https://github.com/nvim-tree/nvim-web-devicons", -- file icons
  "https://github.com/nvim-tree/nvim-tree.lua",
})
require("nvim-tree").setup({
  on_attach = function(bufnr)
    local api = require("nvim-tree.api")
    api.config.mappings.default_on_attach(bufnr)  -- keep all the normal tree keys
    local function opts(desc) return { buffer = bufnr, nowait = true, desc = "nvim-tree: " .. desc } end
    -- Easier than Ctrl-] on a Danish keyboard:
    vim.keymap.set("n", "l", api.tree.change_root_to_node, opts("Make folder the project folder"))
    vim.keymap.set("n", "h", api.tree.change_root_to_parent, opts("Go up one folder"))
  end,
  view = { width = 30 },                    -- sidebar width in columns
  renderer = { group_empty = true },        -- show a/b/c as one line when folders are empty
  update_focused_file = { enable = true },  -- highlight the file you're editing
  filters = { dotfiles = false },           -- show hidden files (toggle with H in the tree)
  sync_root_with_cwd = true,                -- tree follows :cd, and :cd follows the tree
  actions = { change_dir = { global = true } }, -- Ctrl-] on a folder makes it the project folder everywhere
})

-- Fuzzy finder: snacks.nvim picker (keys: Space f... in keymaps.lua)
vim.pack.add({ "https://github.com/folke/snacks.nvim" })
require("snacks").setup({
  picker = { enabled = true },              -- fuzzy finder (Space f...)
  indent = { enabled = true },              -- thin guide lines showing indentation levels
  words = { enabled = true },               -- highlight other uses of the word under the cursor
})

-- Treesitter: better syntax colors and indentation ----------------------------
-- Parsers are compiled with the tree-sitter CLI (brew install tree-sitter-cli).
-- Add languages to the list below; :TSUpdate updates installed parsers.
vim.pack.add({ { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" } })
require("nvim-treesitter").install({ "rust", "toml", "lua", "markdown", "markdown_inline" })
vim.api.nvim_create_autocmd("FileType", {
  desc = "Start Treesitter highlighting + indentation when a parser exists",
  callback = function(args)
    if pcall(vim.treesitter.start, args.buf) then
      vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})
vim.api.nvim_create_autocmd("PackChanged", {
  desc = "Update Treesitter parsers when nvim-treesitter itself is updated",
  callback = function(ev)
    if ev.data.spec.name == "nvim-treesitter" and ev.data.kind == "update" then
      vim.cmd("TSUpdate")
    end
  end,
})

-- Autocomplete: blink.cmp --------------------------------------------------------
-- Tab accepts, Ctrl-n/Ctrl-p or arrows move, Ctrl-Space opens, Ctrl-e closes.
-- Enter always makes a new line.
vim.pack.add({ { src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.*") } })
require("blink.cmp").setup({
  keymap = { preset = "super-tab" },                 -- Tab accepts (and jumps in snippets)
  completion = { documentation = { auto_show = true } }, -- show docs next to the menu
  signature = { enabled = true },                    -- show function parameters while typing
  fuzzy = { implementation = "prefer_rust_with_warning" },
})

-- Language servers (LSP) ---------------------------------------------------------
-- nvim-lspconfig ships ready-made server settings; mason.nvim installs servers
-- (:Mason opens its window). rust-analyzer comes from Homebrew, so Mason isn't
-- needed for Rust, but it's there for other languages.
vim.pack.add({
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/mason-org/mason.nvim",
})
require("mason").setup()

vim.lsp.config("*", { capabilities = require("blink.cmp").get_lsp_capabilities() })
vim.lsp.config("rust_analyzer", {
  settings = {
    ["rust-analyzer"] = {
      check = { command = "clippy" },   -- run clippy on save for extra warnings
    },
  },
})
vim.lsp.enable("rust_analyzer")

vim.diagnostic.config({
  virtual_text = true,       -- show errors/warnings at the end of the line
  severity_sort = true,      -- errors before warnings
  float = { border = "rounded" },
})

vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*.rs",
  desc = "Format Rust files with rustfmt on save",
  callback = function(args) vim.lsp.buf.format({ bufnr = args.buf, timeout_ms = 2000 }) end,
})

-- which-key: press Space (or g, [, ]) and wait to see what the keys do
vim.pack.add({ "https://github.com/folke/which-key.nvim" })
require("which-key").setup({ delay = 400 })
require("which-key").add({
  { "<leader>f", group = "find" },
  { "<leader>r", group = "rust / cargo" },
  { "<leader>g", group = "git" },
  { "<leader>c", group = "code" },
})

-- mini.pairs: typing ( [ { " ' adds the closing one automatically
vim.pack.add({ "https://github.com/nvim-mini/mini.pairs" })
require("mini.pairs").setup()

-- tex2uni.nvim: type TeX names and get Unicode, e.g. @alpha<Space> -> α, @_n<Space> -> ₙ
-- Leader is @ (not the default \) so Rust escapes like "\n" and "\t" are not converted.
-- Converts on Space, Tab or Enter. Type @@ for a literal @.
vim.pack.add({ "https://github.com/Zeta611/tex2uni.nvim" })
require("tex2uni").setup({
  ft = { "*.rs", "*.md", "*.tex" },        -- files where it is active
  abbreviations = { leader = "@" },
})

-- crates.nvim: in Cargo.toml, shows newer versions of your dependencies.
-- Use K for details and gra (code actions) to update a version.
vim.pack.add({ "https://github.com/saecki/crates.nvim" })
require("crates").setup({
  lsp = { enabled = true, actions = true, completion = true, hover = true },
})

-- gitsigns: marks added/changed/removed lines in the left margin (keys in keymaps.lua)
vim.pack.add({ "https://github.com/lewis6991/gitsigns.nvim" })
require("gitsigns").setup()

-- Neogit: git status, stage, commit and push inside Neovim (Space g g)
vim.pack.add({
  "https://github.com/nvim-lua/plenary.nvim", -- helper library Neogit needs
  "https://github.com/NeogitOrg/neogit",
})
require("neogit").setup({})

-- lualine: one status bar at the bottom with useful info --------------------------
-- Left: mode | git branch, changes | errors/warnings | file name
-- Right: language server | file type | position in file
vim.pack.add({ "https://github.com/nvim-lualine/lualine.nvim" })
vim.o.showmode = false                         -- lualine shows the mode, so hide -- INSERT --
require("lualine").setup({
  options = {
    theme = "tokyonight",
    globalstatus = true,                       -- ONE bar for all windows (not one per split)
    section_separators = "",
    component_separators = "│",
  },
  sections = {
    lualine_a = { "mode" },
    lualine_b = { "branch", "diff", "diagnostics" },
    lualine_c = { { "filename", path = 1, symbols = { modified = " ●", readonly = " 🔒" } } },
    lualine_x = { "lsp_status", "filetype" },
    lualine_y = { "progress" },
    lualine_z = { "location" },
  },
})
