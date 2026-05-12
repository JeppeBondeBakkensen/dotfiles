return {
  -- Automatically insert matching brackets, quotes, and parentheses.
  -- Loaded only when entering insert mode because it is only needed while typing.
  {
    "echasnovski/mini.pairs",
    event = "InsertEnter",
    opts = {},
  },

  -- Toggle comments with gcc in normal mode or gc in visual mode.
  -- Lazy loads when one of those keymaps is used.
  {
    "numToStr/Comment.nvim",
    keys = {
      { "gcc", mode = "n", desc = "Toggle comment line" },
      { "gc", mode = { "n", "v" }, desc = "Toggle comment" },
    },
    opts = {},
  },

  -- Show Git changes in the sign column when opening or creating files.
  -- Useful for seeing added, modified, and deleted lines.
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      on_attach = function(bufnr)
        local gs = package.loaded.gitsigns
        local function map(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc, silent = true })
        end

        map("n", "]h", gs.next_hunk, "Next Git hunk")
        map("n", "[h", gs.prev_hunk, "Previous Git hunk")
        map("n", "<leader>gp", gs.preview_hunk, "Preview Git hunk")
        map("n", "<leader>gs", gs.stage_hunk, "Stage Git hunk")
        map("v", "<leader>gs", function()
          gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
        end, "Stage Git hunk")
        map("n", "<leader>gr", gs.reset_hunk, "Reset Git hunk")
        map("v", "<leader>gr", function()
          gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
        end, "Reset Git hunk")
        map("n", "<leader>gb", function()
          gs.blame_line({ full = true })
        end, "Git blame line")
        map("n", "<leader>gd", gs.diffthis, "Git diff file")
      end,
    },
  },
}
