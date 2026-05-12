local ms = require("snippets.tex.context").math
local ls = require("luasnip")
local i = ls.insert_node
local t = ls.text_node

local blackboard_aliases = {
  { "NN", "N" },
  { "ZZ", "Z" },
  { "QQ", "Q" },
  { "RR", "R" },
  { "CC", "C" },
  { "EE", "E" },
  { "PP", "P" },
  { "FF", "F" },
  { "KK", "K" },
}

local snippets = {
  ms("bb", {
    t("\\mathbb{"),
    i(1, "R"),
    t("}"),
  }),
  ms("cal", {
    t("\\mathcal{"),
    i(1),
    t("}"),
  }),
  ms("vec", {
    t("\\mathbf{"),
    i(1),
    t("}"),
  }),
}

for _, alias in ipairs(blackboard_aliases) do
  table.insert(snippets, ms(alias[1], {
    t("\\mathbb{" .. alias[2] .. "}"),
  }))
end

for letter in ("ABCDEFGHIJKLMNOPQRSTUVWXYZ"):gmatch(".") do
  table.insert(snippets, ms("bb" .. letter, {
    t("\\mathbb{" .. letter .. "}"),
  }))
  table.insert(snippets, ms("cal" .. letter, {
    t("\\mathcal{" .. letter .. "}"),
  }))
end

return snippets
