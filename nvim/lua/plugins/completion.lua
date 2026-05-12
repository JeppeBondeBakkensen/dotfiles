local tex_filetypes = { "tex", "plaintex", "bib" }
local latex_filetypes = { "tex", "plaintex" }

local function in_citation_command()
  if not vim.tbl_contains(latex_filetypes, vim.bo.filetype) then
    return false
  end

  local col = vim.api.nvim_win_get_cursor(0)[2]
  local before = vim.api.nvim_get_current_line():sub(1, col)

  return before:match("\\%a*cite%*?%s*%{[^}]*$") ~= nil
    or before:match("\\%a*cite%*?%s*%[[^%]]*%]%s*%{[^}]*$") ~= nil
end

return {
  {
    "L3MON4D3/LuaSnip",
    version = "v2.*",
    event = "InsertEnter",
    config = function()
      require("snippets.tex")
    end,
  },
  {
    "saghen/blink.cmp",
    version = "1.*",
    event = "InsertEnter",
    dependencies = { "L3MON4D3/LuaSnip" },
    opts = {
      keymap = {
        preset = "super-tab",
        ["<Tab>"] = {
          function(cmp)
            if not vim.tbl_contains(tex_filetypes, vim.bo.filetype) then
              return false
            end

            local col = vim.api.nvim_win_get_cursor(0)[2]
            local line = vim.api.nvim_get_current_line():sub(1, col)
            local prefix = line:match("([%a]+)$") or ""

            if in_citation_command() and cmp.is_visible() then
              return cmp.select_and_accept()
            end

            if cmp.is_visible() and #prefix > 1 then
              return cmp.select_and_accept()
            end

            return false
          end,
          "snippet_forward",
          function(cmp)
            if cmp.is_visible() then
              return cmp.select_and_accept()
            end

            return false
          end,
          "fallback",
        },
      },
      completion = {
        list = {
          selection = {
            preselect = function()
              return not require("blink.cmp").snippet_active({ direction = 1 })
            end,
          },
        },
        documentation = {
          auto_show = true,
          auto_show_delay_ms = 500,
        },
      },
      snippets = {
        preset = "luasnip",
      },
      sources = {
        default = { "lsp", "path", "snippets", "buffer" },
        min_keyword_length = function()
          if in_citation_command() then
            return 0
          end

          return vim.tbl_contains(tex_filetypes, vim.bo.filetype) and 2 or 0
        end,
        per_filetype = {
          tex = { "snippets", "bibtex" },
          plaintex = { "snippets", "bibtex" },
          bib = { "snippets" },
        },
        providers = {
          bibtex = {
            name = "BibTeX",
            module = "completion.bibtex",
          },
        },
      },
    },
    opts_extend = { "sources.default" },
  },
}
