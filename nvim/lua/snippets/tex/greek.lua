local ms = require("snippets.tex.context").math
local ls = require("luasnip")
local t = ls.text_node

local greek = {
  { "alpha", "\\alpha" },
  { "beta", "\\beta" },
  { "gamma", "\\gamma" },
  { "delta", "\\delta" },
  { "epsilon", "\\epsilon" },
  { "zeta", "\\zeta" },
  { "eta", "\\eta" },
  { "theta", "\\theta" },
  { "iota", "\\iota" },
  { "kappa", "\\kappa" },
  { "lambda", "\\lambda" },
  { "mu", "\\mu" },
  { "nu", "\\nu" },
  { "xi", "\\xi" },
  { "omicron", "o" },
  { "pi", "\\pi" },
  { "rho", "\\rho" },
  { "sigma", "\\sigma" },
  { "tau", "\\tau" },
  { "upsilon", "\\upsilon" },
  { "phi", "\\phi" },
  { "chi", "\\chi" },
  { "psi", "\\psi" },
  { "omega", "\\omega" },
  { "Gamma", "\\Gamma" },
  { "Delta", "\\Delta" },
  { "Theta", "\\Theta" },
  { "Lambda", "\\Lambda" },
  { "Xi", "\\Xi" },
  { "Pi", "\\Pi" },
  { "Sigma", "\\Sigma" },
  { "Upsilon", "\\Upsilon" },
  { "Phi", "\\Phi" },
  { "Psi", "\\Psi" },
  { "Omega", "\\Omega" },
  { "varepsilon", "\\varepsilon" },
  { "varkappa", "\\varkappa" },
  { "vartheta", "\\vartheta" },
  { "varpi", "\\varpi" },
  { "varrho", "\\varrho" },
  { "varsigma", "\\varsigma" },
  { "varphi", "\\varphi" },
  { "varnothing", "\\varnothing" },
}

local snippets = {}

for _, letter in ipairs(greek) do
  table.insert(snippets, ms(letter[1], {
    t(letter[2]),
  }))
end

return snippets
