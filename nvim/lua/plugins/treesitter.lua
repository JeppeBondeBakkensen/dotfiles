return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "master",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      ensure_installed = {
        "bash",
        "bibtex",
        "c",
        "cpp",
        "c_sharp",
        "cmake",
        "json",
        "lua",
        "markdown",
        "markdown_inline",
        "python",
        "query",
        "vim",
        "vimdoc",
      },
      highlight = {
        enable = true,
        disable = { "bib", "latex", "plaintex", "tex" },
      },
      indent = {
        enable = true,
        disable = { "bib", "latex", "plaintex", "tex" },
      },
    },
    config = function(_, opts)
      require("nvim-treesitter.configs").setup(opts)
    end,
  },
}
