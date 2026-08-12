local M = {}

local api = vim.api

function M.bufremove(buf)
  buf = (buf == nil or buf == 0) and api.nvim_get_current_buf() or buf

  if not api.nvim_buf_is_valid(buf) then return end

  if vim.bo[buf].modified then
    local bufname = api.nvim_buf_get_name(buf)
    local display_name = bufname ~= "" and vim.fn.fnamemodify(bufname, ":t") or "No Name"
    local choice = vim.fn.confirm(string.format("Save changes to %q?", display_name), "&Yes\n&No\n&Cancel")

    if choice == 1 then -- Tombol Yes ditekan
      api.nvim_buf_call(buf, function() vim.cmd("write") end)
    elseif choice == 0 or choice == 3 then -- Tombol Cancel atau Escape
      return
    end
  end

  local windows = vim.fn.win_findbuf(buf)

  for i = 1, #windows do
    local win = windows[i]
    api.nvim_win_call(win, function()
      if not api.nvim_win_is_valid(win) or api.nvim_win_get_buf(win) ~= buf then return end

      local alt = vim.fn.bufnr("#")
      if alt ~= buf and api.nvim_buf_is_valid(alt) and vim.bo[alt].buflisted then
        api.nvim_win_set_buf(win, alt)
        return
      end

      if pcall(vim.cmd, "bprevious") and buf ~= api.nvim_win_get_buf(win) then return end

      local new_buf = api.nvim_create_buf(true, false)
      api.nvim_set_option_value("bufhidden", "wipe", { buf = new_buf })
      api.nvim_win_set_buf(win, new_buf)
    end)
  end

  if api.nvim_buf_is_valid(buf) then
    pcall(api.nvim_buf_delete, buf, { force = true })
  end
end

return M
