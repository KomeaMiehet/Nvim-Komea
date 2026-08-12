return {
  {
    "mfussenegger/nvim-dap",
    keys = {
        { "<C-1>", function() require("dap").toggle_breakpoint() end, desc = "Toggle Breakpoint" },
        { "<C-2>", function() _G.custom_dap_launch_menu() end, desc = "Custom DAP Launch Menu" },
        { "<C-3>", function() require("dap").step_over() end, desc = "Step Over" },
        { "<C-4>", function() require("dap").step_into() end, desc = "Step Into" },
        { "<C-5>", function() require("dap").step_out() end, desc = "Step Out" },
        { "<C-6>", "<cmd>DapClearBreakpoints<cr>", desc = "Clear Breakpoints" },
        { "<C-7>", function() require("dapui").close() end, desc = "Close DAP UI" },
        { "<leader>de", function() require("dapui").eval() end, mode = { "n", "v" }, desc = "Evaluate Expression/Selection" },
        { "<leader>ds", function() require("dapui").float_element("scopes", { enter = true }) end, desc = "Buka DAP UI scopes" },
        { "<leader>dt", function() require("dapui").float_element("stacks", { enter = true }) end, desc = "Buka DAP UI stacks" },
        { "<leader>dn", function() require("dapui").float_element("watches", { enter = true }) end, desc = "Buka DAP UI watches" },
        { "<leader>db", function() require("dapui").float_element("breakpoints", { enter = true }) end, desc = "Buka DAP UI breakpoints" },
    },
    dependencies = {
      {
        "theHamsta/nvim-dap-virtual-text",
        lazy = true,
        opts = {
          enabled = true,
          highlight_changed_variables = true,
          highlight_new_as_changed = true,
          show_stop_reason = true,
          commented = true,
          only_first_definition = false,
          all_references = true,
          clear_on_continue = true,
          display_callback = function(variable, buf, stackframe, node, options)
              if options.virt_text_pos == "inline" then
                  return " = " .. variable.value:gsub("%s+", " ")
              else
                  return variable.name .. " = " .. variable.value:gsub("%s+", " ")
              end
          end,
          virt_text_pos = vim.fn.has("nvim-0.10") == 1 and "inline",
        },
      },
      {
        "rcarriga/nvim-dap-ui",
        dependencies = { "nvim-neotest/nvim-nio" },
        lazy = true,
        keys = {
          { "<leader>du", function() require("dapui").toggle() end, desc = "Toggle DAP UI" },
        },
        config = function()
          local dap, dapui = require("dap"), require("dapui")
          dapui.setup({
            layouts = {
              {
                elements = {
                  { id = "scopes", size = 0.25 },
                  { id = "breakpoints", size = 0.25 },
                  { id = "stacks", size = 0.25 },
                  { id = "watches", size = 0.25 },
                },
                position = "right",
                size = 30,
              },
              {
                elements = {
                  { id = "console", size = 1.0 },
                },
                position = "bottom",
                size = 10,
              },
            },
          })
          dap.listeners.after.event_initialized["dapui_config"] = function() dapui.open() end
          dap.listeners.before.event_terminated["dapui_config"] = function() dapui.close() end
          dap.listeners.before.event_exited["dapui_config"] = function() dapui.close() end
        end,
      },
      {
        "mfussenegger/nvim-dap-python",
        ft = "python",
        config = function()
          local path = "~/.virtualenvs/debugpy/bin/python"
          if vim.fn.executable(vim.fn.getcwd() .. "/.venv/bin/python") == 1 then
            path = vim.fn.getcwd() .. "/.venv/bin/python"
          elseif vim.fn.executable("python") == 1 then
            path = "python"
          end
          require("dap-python").setup(path)
        end,
      },
    },
    config = function()
      local dap = require("dap")

      require("nvim-dap-virtual-text").setup({})

      local signs = {
        DapBreakpoint = { text = "🔴", hl = "DapBreakpoint" },
        DapBreakpointCondition = { text = "🔶", hl = "DapBreakpointCondition" },
        DapLogPoint = { text = "🔷", hl = "DapLogPoint" },
        DapStopped = { text = "👉", hl = "DapStopped", linehl = "DapStoppedLine" },
        DapBreakpointRejected = { text = "❌", hl = "DapBreakpointRejected" },
      }

      for name, config in pairs(signs) do
        vim.fn.sign_define(name, {
          text = config.text,
          texthl = config.hl,
          linehl = config.linehl or "",
          numhl = config.hl,
        })
      end

      vim.keymap.set("n", "<C-Down>", "<C-w>j", { desc = "Pindah ke area terminal" })
      vim.keymap.set("n", "<C-Up>", "<C-w>k", { desc = "Pindah ke skrip utama" })
      vim.keymap.set("t", "<C-Up>", [[<C-\><C-n><C-w>k]], { desc = "Tinggalkan terminal dan pindah ke skrip utama" })

      _G.custom_dap_launch_menu = function()
        local current_dap = require("dap")
        local configs = current_dap.configurations.python or {}
        if #configs == 0 then
          current_dap.continue()
          return
        end

        local choices = {}
        for _, config in ipairs(configs) do
          table.insert(choices, config.name or "Unnamed Config")
        end

        local prompt_text = "  Oki mo pilih debugging yang mana?"
        local temp_lines = { "", prompt_text }

        for i, choice in ipairs(choices) do
          table.insert(temp_lines, "  " .. tostring(i) .. ". " .. choice)
        end

        local max_len = 0
        for _, line in ipairs(temp_lines) do
          local visual_len = vim.fn.strdisplaywidth(line)
          if visual_len > max_len then max_len = visual_len end
        end

        local width = max_len + 6
        local lines = { "", prompt_text, string.rep("─", width) }
        for i, choice in ipairs(choices) do
          table.insert(lines, "  " .. tostring(i) .. ". " .. choice)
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
          title = " Komea's Course ",
          title_pos = "center",
        })

        vim.api.nvim_set_option_value("cursorline", true, { win = win })
        vim.api.nvim_buf_add_highlight(buf, -1, "String", 1, 0, -1)
        vim.api.nvim_buf_add_highlight(buf, -1, "FloatBorder", 2, 0, -1)

        local menu_start_line = 4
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
          if vim.api.nvim_win_is_valid(win) then
            vim.api.nvim_win_close(win, true)
          end
        end

        vim.keymap.set("n", "<CR>", function()
          local cursor = vim.api.nvim_win_get_cursor(win)
          local selected_index = cursor[1] - menu_start_line + 1
          close_win()

          local target_config = configs[selected_index]
          if target_config then
            current_dap.run(target_config)
          end
        end, { buffer = buf, silent = true })

        vim.keymap.set("n", "<Esc>", close_win, { buffer = buf, silent = true })
        vim.keymap.set("n", "q", close_win, { buffer = buf, silent = true })
      end
    end,
  }
}
