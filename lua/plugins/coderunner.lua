local mode_file = vim.fn.stdpath("cache") .. "/code_runner_mode.txt"

local function load_saved_mode()
  local file = io.open(mode_file, "r")
  if file then
    local mode = file:read("*l")
    file:close()
    if mode == "float" or mode == "tab" then
      return mode
    end
  end
  return "float"
end

local function save_mode(mode)
  local file = io.open(mode_file, "w")
  if file then
    file:write(mode)
    file:close()
  end
end

local get_python_cmd = function()
  return vim.fn.has("win32") == 1 and "python -u" or "python3 -u"
end

local function run_in_float(cmd)
  local width, height = math.floor(vim.o.columns * 0.8), math.floor(vim.o.lines * 0.8)
  local buf = vim.api.nvim_create_buf(false, true)
  local win = vim.api.nvim_open_win(buf, true, {
    relative = "editor", style = "minimal", border = "rounded",
    width = width, height = height,
    col = math.floor((vim.o.columns - width) / 2),
    row = math.floor((vim.o.lines - height) / 2),
  })
  vim.fn.termopen(cmd)
  vim.cmd("startinsert")
  vim.keymap.set("t", "<ESC>", function() vim.api.nvim_win_close(win, true) end, { buffer = buf, silent = true })
end

return {
  "CRAG666/code_runner.nvim",
  cmd = { "RunCode", "RunFile", "RunProject", "RunClose" },
  config = function()
    local saved_mode = load_saved_mode()

    require("code_runner").setup({
      mode = saved_mode,
      focus = true,
      startinsert = true,
      filetype = {
        python = get_python_cmd(),
      },
      float = {
        close_key = "<ESC>",
        border = "rounded",
        height = 0.8, width = 0.8, x = 0.5, y = 0.5,
      },
    })
  end,
  keys = {
    { "<leader>r", "", desc = "   Python", mode = "n" },
    { "<leader>rr", "<cmd>RunCode<CR>", desc = "Eksekusi kode python", mode = "n" },
    { "<leader>rf", "<cmd>RunFile<CR>", desc = "Eksekusi file python", mode = "n" },
    { "<leader>ru", function() run_in_float("uv run " .. vim.fn.shellescape(vim.fn.expand("%:p"))) end, desc = "UV Run File Python" },
    { "<leader>rt", function() run_in_float("uv run streamlit run " .. vim.fn.shellescape(vim.fn.expand("%:p"))) end, desc = "UV Streamlit Run Python" },

    {
      "<leader>rm",
      function()
        local width = 34
        local choices = { " Ubah ke Mode Float (Melayang)", " Ubah ke Mode Tab Baru" }
        local lines = { "  Pilih Mode Eksekusi:", string.rep("─", width) }

        for _, choice in ipairs(choices) do
          table.insert(lines, "  • " .. choice)
        end

        local buf = vim.api.nvim_create_buf(false, true)
        vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)

        local height = #lines
        local win = vim.api.nvim_open_win(buf, true, {
          relative = "editor",
          row = (vim.o.lines - height) / 2,
          col = (vim.o.columns - width) / 2,
          width = width,
          height = height,
          style = "minimal",
          border = "rounded",
          title = " Code Runner Mode ",
          title_pos = "center",
        })

        vim.api.nvim_set_option_value("cursorline", true, { win = win })
        vim.api.nvim_buf_add_highlight(buf, -1, "Title", 0, 2, -1)
        vim.api.nvim_buf_add_highlight(buf, -1, "FloatBorder", 1, 0, -1)

        local menu_start_line = 3
        vim.api.nvim_win_set_cursor(win, { menu_start_line, 0 })

        vim.api.nvim_create_autocmd("CursorMoved", {
          buffer = buf,
          callback = function()
            local cursor = vim.api.nvim_win_get_cursor(win)
            if cursor[1] < menu_start_line then
              vim.api.nvim_win_set_cursor(win, { menu_start_line, 0 })
            end
          end,
        })

        local function close_win()
          vim.api.nvim_win_close(win, true)
        end

        vim.keymap.set("n", "<CR>", function()
          local cursor = vim.api.nvim_win_get_cursor(win)
          close_win()

          local coderunner = require("code_runner")
          if cursor[1] == 3 then
            coderunner.setup({ mode = "float" })
            save_mode("float")
            print("Code Runner diubah ke: MODE FLOAT (Disimpan)")
          elseif cursor[1] == 4 then
            coderunner.setup({ mode = "tab" })
            save_mode("tab")
            print("Code Runner diubah ke: MODE TAB (Disimpan)")
          end
        end, { buffer = buf, silent = true })

        vim.keymap.set("n", "<Esc>", close_win, { buffer = buf, silent = true })
        vim.keymap.set("n", "q", close_win, { buffer = buf, silent = true })
      end,
      desc = "Menu Opsi Mode Code Runner",
      mode = "n",
    },
  },
}
