return {
  {
    "lervag/vimtex",
    ft = { "tex", "plaintex", "bib" },
    init = function()
      vim.g.tex_flavor = "latex"
      vim.g.vimtex_compiler_method = "latexmk"
      vim.g.vimtex_quickfix_mode = 0
      vim.g.vimtex_view_method = "sioyek"
      vim.g.vimtex_view_sioyek_exe = "/opt/homebrew/bin/sioyek"
      vim.g.vimtex_syntax_custom_cmds = {
        { name = "N", cmdre = "N>", mathmode = 1, concealchar = "ℕ" },
        { name = "Z", cmdre = "Z>", mathmode = 1, concealchar = "ℤ" },
        { name = "Q", cmdre = "Q>", mathmode = 1, concealchar = "ℚ" },
        { name = "R", cmdre = "R>", mathmode = 1, concealchar = "ℝ" },
        { name = "C", cmdre = "C>", mathmode = 1, concealchar = "ℂ" },
        { name = "E", cmdre = "E>", mathmode = 1, concealchar = "𝔼" },
        { name = "P", cmdre = "P>", mathmode = 1, concealchar = "ℙ" },
        { name = "Prob", mathmode = 1, conceal = 1 },
        { name = "var", mathmode = 1, conceal = 1 },
        { name = "cov", mathmode = 1, conceal = 1 },
        { name = "eps", cmdre = "eps>", mathmode = 1, concealchar = "ε" },
        { name = "dd", cmdre = "dd>", mathmode = 1 },
        { name = "pd", cmdre = "pd>", mathmode = 1, concealchar = "∂" },
        { name = "inner", mathmode = 1 },
        { name = "abs", mathmode = 1 },
        { name = "norm", mathmode = 1 },
      }
    end,
    keys = {
      { "<leader>ll", "<cmd>VimtexCompile<cr>", desc = "Compile LaTeX" },
      { "<leader>lv", "<cmd>VimtexView<cr>", desc = "View PDF" },
      { "<leader>lc", "<cmd>VimtexClean<cr>", desc = "Clean LaTeX files" },
      { "<leader>le", "<cmd>VimtexErrors<cr>", desc = "LaTeX errors" },
      { "<leader>lt", "<cmd>VimtexTocToggle<cr>", desc = "Toggle LaTeX TOC" },
      { "<leader>lT", "<cmd>VimtexTocOpen<cr>", desc = "Open LaTeX TOC" },
      { "<leader>ln", "<plug>(vimtex-]])", desc = "Next section" },
      { "<leader>lp", "<plug>(vimtex-[[)", desc = "Previous section" },
    },
  },
}
