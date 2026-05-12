local context = require("snippets.tex.context")
local ms = context.math
local ts = context.text
local ls = require("luasnip")
local i = ls.insert_node
local t = ls.text_node

return {
  ts("dm", {
    t({ "\\[", "  " }),
    i(1),
    t({ "", "\\]" }),
  }),
  ts("im", {
    t("\\( "),
    i(1),
    t(" \\)"),
  }),
  ts("ali", {
    t({ "\\begin{align*}", "  " }),
    i(1),
    t({ "", "\\end{align*}" }),
  }),
  ts("eq", {
    t({ "\\begin{equation}", "  " }),
    i(1),
    t({ "", "\\end{equation}" }),
  }),
  ms("case", {
    t({ "\\begin{cases}", "  " }),
    i(1),
    t(" & "),
    i(2),
    t({ " \\\\", "  " }),
    i(3),
    t(" & "),
    i(4),
    t({ "", "\\end{cases}" }),
  }),
  ms("mat", {
    t({ "\\begin{pmatrix}", "  " }),
    i(1),
    t({ "", "\\end{pmatrix}" }),
  }),
  ts("itemize", {
    t({ "\\begin{itemize}", "  \\item " }),
    i(1),
    t({ "", "\\end{itemize}" }),
  }),
  ts("itm", {
    t({ "\\begin{itemize}", "  \\item " }),
    i(1),
    t({ "", "\\end{itemize}" }),
  }),
  ts("enumerate", {
    t({ "\\begin{enumerate}", "  \\item " }),
    i(1),
    t({ "", "\\end{enumerate}" }),
  }),
  ts("enum", {
    t({ "\\begin{enumerate}", "  \\item " }),
    i(1),
    t({ "", "\\end{enumerate}" }),
  }),
  ts("item", {
    t("\\item "),
    i(1),
  }),
  ts("alg", {
    t({
      "\\begin{algorithm}",
      "  \\caption{",
    }),
    i(1, "Algorithm"),
    t({
      "}",
      "  \\begin{algorithmic}",
      "    ",
    }),
    i(0),
    t({
      "",
      "  \\end{algorithmic}",
      "\\end{algorithm}",
    }),
  }),
  ms("frac", {
    t("\\frac{"),
    i(1),
    t("}{"),
    i(2),
    t("}"),
  }),
  ms("sqrt", {
    t("\\sqrt{"),
    i(1),
    t("}"),
  }),
  ms("sq", {
    t("\\sqrt{"),
    i(1),
    t("}"),
  }),
  ms("abs", {
    t("\\abs{"),
    i(1),
    t("}"),
  }),
  ms("norm", {
    t("\\norm{"),
    i(1),
    t("}"),
  }),
  ms("inner", {
    t("\\inner{"),
    i(1),
    t("}{"),
    i(2),
    t("}"),
  }),
  ms("set", {
    t("\\{ "),
    i(1),
    t(" \\}"),
  }),
  ms("suchthat", {
    t("\\left\\{ "),
    i(1, "x"),
    t(" \\mid "),
    i(2),
    t(" \\right\\}"),
  }),
  ms("ceilwrap", {
    t("\\left\\lceil "),
    i(1),
    t(" \\right\\rceil"),
  }),
  ms("floorwrap", {
    t("\\left\\lfloor "),
    i(1),
    t(" \\right\\rfloor"),
  }),
  ms("braces", {
    t("\\left\\{ "),
    i(1),
    t(" \\right\\}"),
  }),
  ms("paren", {
    t("\\left( "),
    i(1),
    t(" \\right)"),
  }),
  ms("bracket", {
    t("\\left[ "),
    i(1),
    t(" \\right]"),
  }),
}
