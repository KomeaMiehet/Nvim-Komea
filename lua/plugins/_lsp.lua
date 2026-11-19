return {
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      {
        "williamboman/mason.nvim",
        build = ":MasonUpdate",
        cmd = { "Mason", "MasonInstall", "MasonUninstall", "MasonLog" },
        opts = function(_, opts)
          local ok, user_icons = pcall(require, "user.icons")
          local border_style = (ok and user_icons.ui and user_icons.ui.Border) or "rounded"

          opts.ui = {
            border = border_style,
            icons = {
              package_pending = "⏳",
              package_installed = "✓",
              package_uninstalled = "○",
            },
          }
          opts.max_concurrent_installers = 4
          return opts
        end,
      },
      { "williamboman/mason-lspconfig.nvim" },
      "saghen/blink.cmp",
    },
    config = function()
      require("mason").setup()
      require("mason-lspconfig").setup({
        ensure_installed = { "pylsp", "ruff" },
      })

      vim.diagnostic.config({
        underline = false,
        virtual_text = false,
        update_in_insert = false,
        severity_sort = true,
        virtual_lines = { current_line = true },
        signs = {
          text = {
            [vim.diagnostic.severity.ERROR] = " ",
            [vim.diagnostic.severity.WARN]  = " ",
            [vim.diagnostic.severity.HINT]  = " ",
            [vim.diagnostic.severity.INFO]  = " ",
          },
        },
      })

      local function format_python_buffer()
        local bufnr = vim.api.nvim_get_current_buf()
        local filepath = vim.api.nvim_buf_get_name(bufnr)
        if filepath == "" then return end

        -- Simpan file terlebih dahulu agar ruff membaca isi terbaru di disk
        vim.cmd("silent! noautocmd write")

        vim.system({
          "ruff", "check",
          "--select", "I,F,C4,E,SIM,B,S,UP,PL",
          "--ignore", "EXE002",
          "--target-version", "py314",
          "--fix", "--unsafe-fixes",
          filepath,
        }, {}, function()
          vim.system({
            "ruff", "format",
            "--target-version", "py314",
            filepath,
          }, {}, function()
            vim.schedule(function()
              if vim.api.nvim_buf_is_valid(bufnr) then
                local view = vim.fn.winsaveview()
                vim.cmd("silent! edit!")
                vim.fn.winrestview(view)
              end
            end)
          end)
        end)
      end

      vim.api.nvim_create_autocmd("BufWritePre", {
        pattern = "*.py",
        group = vim.api.nvim_create_augroup("PythonFormat", { clear = true }),
        callback = format_python_buffer,
      })

      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
        callback = function(ev)
          local bufnr = ev.buf

          vim.schedule(function()
            local wk_ok, wk = pcall(require, "which-key")
            if wk_ok then
              wk.add({ { "<leader>l", group = "LSP / Code", buffer = bufnr } })
            end
          end)

          local map = function(keys, func, desc)
            vim.keymap.set("n", keys, func, { buffer = bufnr, desc = desc })
          end

          map("gD", vim.lsp.buf.declaration, "Goto declaration")
          map("gd", vim.lsp.buf.definition, "Goto definition")
          map("<C-LeftMouse>", vim.lsp.buf.definition, "Goto definition")
          map("K", vim.lsp.buf.hover, "Hover")
          map("gI", vim.lsp.buf.implementation, "Goto implementation")
          map("gr", vim.lsp.buf.references, "References")
          map("gl", vim.diagnostic.open_float, "Show line diagnostics")

          map("<leader>lf", function() vim.lsp.buf.format({ async = true }) end, "Format")
          map("<leader>li", "<cmd>LspInfo<cr>", "Information")
          map("<leader>lI", "<cmd>Mason<cr>", "Mason Information")
          map("<leader>la", vim.lsp.buf.code_action, "Code Action")
          map("<leader>lj", function() vim.diagnostic.goto_next({ buffer = 0 }) end, "Next Diagnostic")
          map("<leader>lk", function() vim.diagnostic.goto_prev({ buffer = 0 }) end, "Prev Diagnostic")
          map("<leader>lr", vim.lsp.buf.rename, "Rename")
          map("<leader>ls", vim.lsp.buf.signature_help, "Signature help")
          map("<leader>lq", vim.diagnostic.setloclist, "Quickfix")
        end,
      })

      local blink_cmp = require("blink.cmp")
      local mason_lsp = require("mason-lspconfig")

      local capabilities = blink_cmp.get_lsp_capabilities({
        textDocument = { foldingRange = { dynamicRegistration = false, lineFoldingOnly = true } },
      })

      local installed_servers = mason_lsp.get_installed_servers()
      for i = 1, #installed_servers do
        local server_name = installed_servers[i]
        local option = { capabilities = capabilities }

        -- Jalankan pcall pengecekan kustom file server secara aman
        local require_ok, conf_opts = pcall(require, "plugins.lsp." .. server_name)
        if require_ok and type(conf_opts) == "table" then
          option = vim.tbl_deep_extend("force", option, conf_opts)
        end

        if server_name == "ruff" then
          option = vim.tbl_deep_extend("force", option, {
            init_options = {
              settings = {
                lint = {
                  ignore = { "EXE002" },
                },
              },
            },
          })
        end

        vim.lsp.config(server_name, option)
        vim.lsp.enable(server_name)
      end
    end,
  },
}
