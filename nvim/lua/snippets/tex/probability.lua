local ms = require("snippets.tex.context").math
local ls = require("luasnip")
local i = ls.insert_node
local t = ls.text_node

return {
  ms("P", {
    t("\\P"),
  }),
  ms("Pr", {
    t("\\mathbb{P}"),
  }),
  ms("Prob", {
    t("\\Prob{"),
    i(1),
    t("}"),
  }),
  ms("Exp", {
    t("\\mathbb{E}"),
  }),
  ms("Ind", {
    t("\\mathbf{1}"),
  }),
  ms("indep", {
    t("\\perp\\!\\!\\!\\perp"),
  }),
  ms("asto", {
    t("\\xrightarrow{\\text{a.s.}}"),
  }),
  ms("pto", {
    t("\\xrightarrow{p}"),
  }),
  ms("dto", {
    t("\\xrightarrow{d}"),
  }),
  ms("prob", {
    t("\\mathbb{P}\\left("),
    i(1),
    t("\\right)"),
  }),
  ms("expect", {
    t("\\mathbb{E}\\left["),
    i(1),
    t("\\right]"),
  }),
  ms("condexp", {
    t("\\mathbb{E}\\left["),
    i(1),
    t(" \\mid "),
    i(2),
    t("\\right]"),
  }),
  ms("variance", {
    t("\\operatorname{Var}\\left("),
    i(1),
    t("\\right)"),
  }),
  ms("var", {
    t("\\var{"),
    i(1),
    t("}"),
  }),
  ms("cov", {
    t("\\cov{"),
    i(1),
    t("}"),
  }),
  ms("indicator", {
    t("\\mathbf{1}_{\\{"),
    i(1),
    t("\\}}"),
  }),
  ms("iid", {
    i(1, "X_i"),
    t(" \\overset{\\mathrm{iid}}{\\sim} "),
    i(2),
  }),
  ms("dist", {
    i(1, "X"),
    t(" \\sim "),
    i(2),
  }),
}
