-- ~/.config/nvim/lua/autoscroll.lua  (copied from the old config)
-- Scroll while selecting with the mouse: drag to the top or bottom line of
-- the window (or past it) and the view keeps scrolling and the selection keeps
-- growing, also while the mouse is held still. The terminal only reports
-- mouse movement, so a timer does the scrolling.
local interval = 40 -- milliseconds per line
local timer = vim.uv.new_timer()
local scrolling = { window = nil, direction = 0 }

local left_drag = vim.keycode('<LeftDrag>')
local left_release = vim.keycode('<LeftRelease>')
local left_mouse = vim.keycode('<LeftMouse>')

local function stop()
  timer:stop()
  scrolling.window, scrolling.direction = nil, 0
end

local function step()
  local window = scrolling.window
  if not window or not vim.api.nvim_win_is_valid(window) then
    stop()
    return
  end
  vim.api.nvim_win_call(window, function()
    local view = vim.fn.winsaveview()
    local last_line = vim.api.nvim_buf_line_count(0)
    if scrolling.direction < 0 then
      if view.topline <= 1 then
        vim.api.nvim_win_set_cursor(0, { 1, 0 })
        return
      end
      vim.fn.winrestview({ topline = view.topline - 1 })
      vim.api.nvim_win_set_cursor(0, { vim.fn.line('w0'), 0 })
    else
      local bottom = vim.fn.line('w$')
      if bottom < last_line then
        vim.fn.winrestview({ topline = view.topline + 1 })
      end
      vim.api.nvim_win_set_cursor(0, { math.min(vim.fn.line('w$'), last_line), 0 })
    end
  end)
  vim.cmd.redraw()
end

-- Called after Neovim has handled the drag, so the selection is up to date.
local function after_drag()
  local mouse = vim.fn.getmousepos()
  local window = vim.api.nvim_get_current_win()
  local top = vim.fn.win_screenpos(window)[1]
  local bottom = top + vim.api.nvim_win_get_height(window) - 1

  local direction = 0
  if mouse.screenrow <= top then
    direction = -1
  elseif mouse.screenrow >= bottom then
    direction = 1
  end

  if direction == 0 then
    stop()
  elseif scrolling.direction ~= direction or scrolling.window ~= window then
    scrolling.window, scrolling.direction = window, direction
    timer:stop()
    timer:start(interval, interval, vim.schedule_wrap(step))
  end
end

vim.on_key(function(key)
  if key == left_drag then
    vim.schedule(after_drag)
  elseif key == left_release or key == left_mouse then
    vim.schedule(stop)
  end
end, vim.api.nvim_create_namespace('mouse_autoscroll'))
