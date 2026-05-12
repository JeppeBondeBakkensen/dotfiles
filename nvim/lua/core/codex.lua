local M = {}
local codex_bufnr
local codex_winid
local codex_model

local function project_root()
  local current = vim.api.nvim_buf_get_name(0)
  return vim.fs.root(current ~= "" and current or vim.fn.getcwd(), { ".git" }) or vim.fn.getcwd()
end

local function codex_command()
  if vim.fn.executable("codex") == 1 then
    return "codex"
  end

  local extension_matches = vim.fn.glob(
    vim.fn.expand("~/.vscode/extensions/openai.chatgpt-*/bin/macos-aarch64/codex"),
    false,
    true
  )

  table.sort(extension_matches)
  local extension_codex = extension_matches[#extension_matches]
  if extension_codex and vim.fn.executable(extension_codex) == 1 then
    return vim.fn.shellescape(extension_codex)
  end

  return nil
end

local function valid_window(winid)
  return winid and vim.api.nvim_win_is_valid(winid)
end

local function valid_buffer(bufnr)
  return bufnr and vim.api.nvim_buf_is_valid(bufnr)
end

local function apply_panel_style()
  vim.api.nvim_set_hl(0, "CodexPanelNormal", { bg = "#1f2335" })
  vim.api.nvim_set_hl(0, "CodexPanelNormalNC", { bg = "#1b1e2d" })
  vim.api.nvim_set_hl(0, "CodexPanelWinSeparator", { fg = "#7aa2f7", bg = "#1f2335" })

  vim.wo.winhighlight = table.concat({
    "Normal:CodexPanelNormal",
    "NormalNC:CodexPanelNormalNC",
    "EndOfBuffer:CodexPanelNormal",
    "WinSeparator:CodexPanelWinSeparator",
    "SignColumn:CodexPanelNormal",
  }, ",")
end

local function focus_or_split()
  if valid_window(codex_winid) then
    vim.api.nvim_set_current_win(codex_winid)
    apply_panel_style()
    return true
  end

  vim.cmd("botright 80vsplit")
  codex_winid = vim.api.nvim_get_current_win()
  apply_panel_style()
  return false
end

local function open_codex(args)
  local executable = codex_command()
  if not executable then
    vim.notify(
      "codex is not on PATH. Install it with `npm install -g @openai/codex` or `brew install --cask codex`.",
      vim.log.levels.ERROR
    )
    return
  end

  local root = project_root()
  local command = executable
  if codex_model and codex_model ~= "" then
    command = command .. " --model " .. vim.fn.shellescape(codex_model)
  end
  if args and args ~= "" then
    command = command .. " " .. args
  end

  local had_window = focus_or_split()
  vim.cmd("lcd " .. vim.fn.fnameescape(root))

  if had_window and valid_buffer(codex_bufnr) then
    vim.cmd("startinsert")
    return
  end

  vim.cmd("terminal " .. command)
  codex_bufnr = vim.api.nvim_get_current_buf()
  vim.bo.buflisted = false
  vim.bo.filetype = "codex"
  vim.cmd("startinsert")
end

function M.open(args)
  open_codex(args)
end

function M.open_for_current_file()
  local file = vim.api.nvim_buf_get_name(0)
  if file == "" then
    open_codex()
    return
  end

  local root = project_root()
  local relative = vim.fn.fnamemodify(file, ":.")
  if file:sub(1, #root) == root then
    relative = file:sub(#root + 2)
  end

  open_codex(vim.fn.shellescape("Use " .. relative .. " as the main context."))
end

function M.toggle()
  if valid_window(codex_winid) then
    vim.api.nvim_win_close(codex_winid, true)
    codex_winid = nil
    return
  end

  if valid_buffer(codex_bufnr) then
    focus_or_split()
    vim.api.nvim_win_set_buf(codex_winid, codex_bufnr)
    vim.cmd("startinsert")
    return
  end

  M.open()
end

function M.focus_code()
  if valid_window(codex_winid) then
    vim.cmd("wincmd p")
  end
end

function M.set_model(model)
  codex_model = model
  vim.notify("Codex model: " .. model .. ". Restart the Codex panel for an existing session to use it.")
end

function M.setup()
  vim.api.nvim_create_user_command("Codex", function(opts)
    M.open(opts.args)
  end, { nargs = "*" })

  vim.api.nvim_create_user_command("CodexToggle", function()
    M.toggle()
  end, {})

  vim.api.nvim_create_user_command("CodexFile", function()
    M.open_for_current_file()
  end, {})

  vim.api.nvim_create_user_command("CodexModel", function(opts)
    M.set_model(opts.args)
    M.open()
  end, { nargs = 1 })

  vim.keymap.set("n", "<leader>ai", function()
    M.open()
  end, { desc = "Open Codex" })

  vim.keymap.set({ "n", "t" }, "<leader>at", function()
    M.toggle()
  end, { desc = "Toggle Codex" })

  vim.keymap.set("n", "<leader>af", function()
    M.open_for_current_file()
  end, { desc = "Open Codex for current file" })

  vim.keymap.set("n", "<leader>aa", function()
    M.open()
  end, { desc = "Focus Codex" })

  vim.keymap.set("t", "<leader>aa", function()
    vim.cmd([[execute "normal! \<C-\>\<C-n>"]])
    M.focus_code()
  end, { desc = "Focus code" })

  vim.keymap.set("n", "<leader>am", function()
    vim.ui.input({ prompt = "Codex model: ", default = codex_model or "" }, function(input)
      if input and input ~= "" then
        M.set_model(input)
        M.open()
      end
    end)
  end, { desc = "Open Codex with model" })
end

return M
