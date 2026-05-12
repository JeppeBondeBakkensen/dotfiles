local M = {}

local writing_filetypes = {
  bib = true,
  gitcommit = true,
  markdown = true,
  plaintex = true,
  tex = true,
  text = true,
}

local function is_writing_buffer(bufnr)
  if not vim.api.nvim_buf_is_loaded(bufnr) then
    return false
  end

  return writing_filetypes[vim.bo[bufnr].filetype] == true
end

local function apply_english_to_buffer(bufnr)
  if not is_writing_buffer(bufnr) then
    return
  end

  vim.bo[bufnr].spelllang = "en_us"

  local winid = vim.fn.bufwinid(bufnr)
  if winid ~= -1 then
    vim.wo[winid].spell = true
  end
end

function M.apply_to_all_buffers()
  vim.opt.spelllang = "en_us"

  for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
    apply_english_to_buffer(bufnr)
  end
end

function M.status()
  local clients = vim.tbl_map(function(client)
    return client.name
  end, vim.lsp.get_clients({ bufnr = 0 }))

  vim.notify("spelllang=" .. vim.bo.spelllang .. ", lsp=" .. table.concat(clients, ", "))
end

function M.setup()
  vim.api.nvim_create_user_command("LangEnglish", function()
    M.apply_to_all_buffers()
    vim.notify("Writing language: English")
  end, {})

  vim.api.nvim_create_user_command("LangStatus", function()
    M.status()
  end, {})

  vim.keymap.set("n", "<leader>ue", function()
    M.apply_to_all_buffers()
    vim.notify("Writing language: English")
  end, { desc = "Use English spelling" })

  vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("user_writing_language", { clear = true }),
    pattern = vim.tbl_keys(writing_filetypes),
    callback = function(event)
      apply_english_to_buffer(event.buf)
    end,
  })
end

return M
