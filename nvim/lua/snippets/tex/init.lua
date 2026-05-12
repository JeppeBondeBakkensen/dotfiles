local ls = require("luasnip")

local modules = {
  "snippets.tex.preamble",
  "snippets.tex.bibliography",
  "snippets.tex.wrappers",
  "snippets.tex.calculus",
  "snippets.tex.probability",
  "snippets.tex.greek",
  "snippets.tex.symbols",
  "snippets.tex.operators",
  "snippets.tex.alphabets",
}

local tex = {}

for _, module in ipairs(modules) do
  vim.list_extend(tex, require(module))
end

ls.add_snippets("tex", tex)
ls.add_snippets("plaintex", tex)
ls.add_snippets("bib", tex)
