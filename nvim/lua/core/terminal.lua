local M = {}

local terminal_bufnr
local terminal_winid

local function valid_window(winid)
  return winid and vim.api.nvim_win_is_valid(winid)
end

local function valid_buffer(bufnr)
  return bufnr and vim.api.nvim_buf_is_valid(bufnr)
end

function M.toggle()
  if valid_window(terminal_winid) then
    vim.api.nvim_win_close(terminal_winid, true)
    terminal_winid = nil
    return
  end

  vim.cmd("botright 15split")
  terminal_winid = vim.api.nvim_get_current_win()

  if valid_buffer(terminal_bufnr) then
    vim.api.nvim_win_set_buf(terminal_winid, terminal_bufnr)
  else
    vim.cmd("terminal")
    terminal_bufnr = vim.api.nvim_get_current_buf()
  end

  vim.cmd("startinsert")
end

function M.setup()
  vim.api.nvim_create_user_command("TermToggle", M.toggle, {})
end

return M
