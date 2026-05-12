return {
  {
    "stevearc/conform.nvim",
    cmd = "ConformInfo",
    keys = {
      {
        "<leader>cf",
        function()
          require("conform").format({
            async = true,
            lsp_format = "fallback",
          })
        end,
        mode = { "n", "v" },
        desc = "Format file",
      },
    },
    opts = {
      formatters_by_ft = {
        python = { "ruff_format", "ruff_organize_imports" },
        c = { "clang_format" },
        cpp = { "clang_format" },
        h = { "clang_format" },
        hpp = { "clang_format" },
        cs = { "csharpier" },
        tex = { "latexindent" },
      },
      formatters = {
        clang_format = {
          command = "xcrun",
          args = { "clang-format", "--style=file", "--assume-filename", "$FILENAME" },
        },
      },
    },
  },
}
