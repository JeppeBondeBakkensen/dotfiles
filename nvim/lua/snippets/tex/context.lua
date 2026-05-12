local ls = require("luasnip")

local M = {}

function M.in_mathzone()
  if vim.fn.exists("*vimtex#syntax#in_mathzone") == 0 then
    return false
  end

  local ok, result = pcall(vim.fn["vimtex#syntax#in_mathzone"])
  return ok and result == 1
end

function M.in_text()
  return not M.in_mathzone()
end

local function snippet(trigger, nodes, condition)
  return ls.snippet({
    trig = trigger,
    condition = condition,
    show_condition = condition,
  }, nodes)
end

function M.math(trigger, nodes)
  return snippet(trigger, nodes, M.in_mathzone)
end

function M.text(trigger, nodes)
  return snippet(trigger, nodes, M.in_text)
end

return M
