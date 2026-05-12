local ms = require("snippets.tex.context").math
local ls = require("luasnip")
local t = ls.text_node

local commands = {
  "argmin",
  "argmax",
  "diag",
  "rank",
  "tr",
  "Span",
  "Var",
  "Cov",
  "Corr",
  "Bern",
  "Bin",
  "Geom",
  "Pois",
  "Unif",
  "Normal",
  "supp",
  "poly",
  "polylog",
}

local snippets = {
  ms("distExp", {
    t("\\operatorname{Exp}"),
  }),
  ms("bigO", {
    t("\\mathcal{O}"),
  }),
  ms("bigo", {
    t("\\mathcal{O}"),
  }),
  ms("smallo", {
    t("o"),
  }),
  ms("bigTheta", {
    t("\\Theta"),
  }),
  ms("bigOmega", {
    t("\\Omega"),
  }),
}

for _, command in ipairs(commands) do
  table.insert(snippets, ms(command, {
    t("\\operatorname{" .. command .. "}"),
  }))
end

return snippets
