local servers = {
  lua_ls = {},
  pyright = {},
  ruff = {},
  clangd = {},
  texlab = {},
  harper_ls = {
    filetypes = {
      "bib",
      "gitcommit",
      "markdown",
      "plaintex",
      "tex",
      "text",
    },
    settings = {
      ["harper-ls"] = {
        dialect = "American",
        diagnosticSeverity = "warning",
        linters = {
          SpellCheck = true,
          SpelledNumbers = false,
          AnA = true,
          SentenceCapitalization = true,
          UnclosedQuotes = true,
          WrongQuotes = false,
          LongSentences = true,
          RepeatedWords = true,
          Spaces = true,
          Matcher = true,
          CorrectNumberSuffix = true,
        },
      },
    },
  },
  csharp_ls = {},
}

local ensure_installed = vim.tbl_keys(servers)

if vim.fn.executable("dotnet") == 0 then
  ensure_installed = vim.tbl_filter(function(server)
    return server ~= "csharp_ls"
  end, ensure_installed)
end

local function should_enable(server)
  if server == "csharp_ls" and vim.fn.executable("csharp-ls") == 0 then
    return false
  end

  return true
end

return {
  {
    "mason-org/mason.nvim",
    cmd = "Mason",
    opts = {},
  },
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig",
      "saghen/blink.cmp",
    },
    opts = {
      ensure_installed = ensure_installed,
      automatic_enable = false,
    },
  },
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "mason-org/mason.nvim",
      "mason-org/mason-lspconfig.nvim",
      "saghen/blink.cmp",
    },
    config = function()
      vim.diagnostic.config({
        virtual_text = true,
        signs = true,
        underline = true,
        update_in_insert = false,
        severity_sort = true,
      })

      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("user_lsp_keymaps", { clear = true }),
        callback = function(event)
          local map = function(keys, action, desc)
            vim.keymap.set("n", keys, action, {
              buffer = event.buf,
              silent = true,
              desc = desc,
            })
          end

          map("gd", vim.lsp.buf.definition, "Go to definition")
          map("gD", vim.lsp.buf.declaration, "Go to declaration")
          map("gr", vim.lsp.buf.references, "Show references")
          map("K", vim.lsp.buf.hover, "Show documentation")
          map("<leader>ca", vim.lsp.buf.code_action, "Code action")
          map("<leader>cr", vim.lsp.buf.rename, "Rename symbol")
          map("<leader>cd", vim.diagnostic.open_float, "Line diagnostics")
          map("[d", vim.diagnostic.goto_prev, "Previous diagnostic")
          map("]d", vim.diagnostic.goto_next, "Next diagnostic")
        end,
      })

      for server, config in pairs(servers) do
        if should_enable(server) then
          vim.lsp.config(server, vim.tbl_deep_extend("force", config, {
            capabilities = require("blink.cmp").get_lsp_capabilities(config.capabilities),
          }))
          vim.lsp.enable(server)
        end
      end
    end,
  },
}
