return {
  "saghen/blink.cmp",
  event = { "InsertEnter", "CmdlineEnter" },
  module = "blink.cmp",
  dependencies = {},
  version = "1.*",

  init = function()
    vim.g.blink_cmp_loaded = true
  end,

  opts = function()
    vim.schedule(function()
      local highlights = {
        OkiPmenu    = { bg = "#11111b", fg = "#f5c2e7" },
        OkiBorder   = { bg = "#11111b", fg = "#00f5ff" },
        OkiPmenuSel = { bg = "#313244", fg = "#00ff7f", bold = true, italic = true },
        BlinkCmpKindFunction  = { fg = "#38bdf8", bold = true },
        BlinkCmpKindMethod    = { fg = "#60a5fa" },
        BlinkCmpKindVariable  = { fg = "#f472b6" },
        BlinkCmpKindKeyword   = { fg = "#c084fc", bold = true },
        BlinkCmpKindClass     = { fg = "#fbbf24" },
        BlinkCmpKindInterface = { fg = "#2dd4bf" },
        BlinkCmpKindSnippet   = { fg = "#f87171", italic = true },
        BlinkCmpKindFile      = { fg = "#94a3b8" },

        SnippetTabstop         = { bg = "NONE" },
        BlinkCmpSnippetActive  = { bg = "NONE" },
      }

      for name, def in pairs(highlights) do
        vim.api.nvim_set_hl(0, name, def)
      end
    end)

    local get_kind_icons = function()
      local ok_icons, user_icons = pcall(require, "user.icons")
      return ok_icons and user_icons.kind2 or {}
    end

    local fuzzy_impl = "native"
    if vim.fn.has("win32") == 1 then
      fuzzy_impl = "lua"
    end

    return {
      snippets = {
        preset = "default",
      },
      appearance = {
        use_nvim_cmp_as_default = true,
        nerd_font_variant = "mono",
        kind_icons = get_kind_icons(),
      },
      completion = {
        accept = { auto_brackets = { enabled = false } },
        ghost_text = { enabled = true },
        menu = {
          direction_priority = { "s", "n" },
          border = "rounded",
          winhighlight = "Normal:OkiPmenu,FloatBorder:OkiBorder,CursorLine:OkiPmenuSel,Search:None",
          scrollbar = false,
          draw = {
            padding = 2,
            gap = 1,
            treesitter = { "lsp" },
            columns = { { "kind_icon" }, { "label", "label_description", gap = 1 }, { "kind" } },
          },
        },
        documentation = {
          auto_show = false,
          window = {
            border = "rounded",
            winhighlight = "Normal:OkiPmenu,FloatBorder:OkiBorder,Search:None",
            direction_priority = { menu_north = { "e", "w" }, menu_south = { "e", "w" } },
          },
        },
      },
      signature = { enabled = false },
      sources = {
        default = { "lsp", "path", "snippets", "buffer" },
      },
      fuzzy = { implementation = "lua" },

      keymap = {
        preset = "none",
        ["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
        ["<CR>"] = {
          function(cmp)
            local selected_item = cmp.get_selected_item()
            if selected_item then
              local label = selected_item.label or ""
              local kind = selected_item.kind
              local python_builtins = { str = true, int = true, float = true, dict = true, list = true, set = true, tuple = true, bool = true }
              if kind == 7 or kind == 3 or python_builtins[label] then
                cmp.accept({
                  callback = function()
                    vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("()<Left>", true, true, true), "n", true)
                  end
                })
                return true
              end
            end
            return cmp.accept()
          end,
          "fallback"
        },
        ["<Tab>"] = {
          function(cmp)
            if cmp.snippet_active() then return cmp.accept() end
            return cmp.select_next({ auto_insert = true })
          end,
          "snippet_forward",
          "fallback",
        },
        ["<S-Tab>"] = {
          function(cmp)
            if cmp.snippet_active() then return cmp.snippet_backward() end
            return cmp.select_prev()
          end,
          "fallback",
        },
        ["<C-e>"] = { "hide", "fallback" },
        ["<Up>"] = { "select_prev", "fallback" },
        ["<Down>"] = { "select_next", "fallback" },
        ["<C-p>"] = { "select_prev", "fallback" },
        ["<C-n>"] = { "select_next", "fallback" },
        ["<C-b>"] = { "scroll_documentation_up", "fallback" },
        ["<C-f>"] = { "scroll_documentation_down", "fallback" },
      },

      cmdline = {
        completion = { menu = { auto_show = true } },
        keymap = {
          preset = "none",
          ["<CR>"] = { "accept", "fallback" },
          ["<C-e>"] = { "hide", "fallback" },
          ["<C-p>"] = { "select_prev", "fallback" },
          ["<C-n>"] = { "select_next", "fallback" },
          ["<Up>"] = {
            function(cmp)
              if cmp.is_visible() then return cmp.select_prev() end
              vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Up>", true, true, true), "n", true)
              return true
            end
          },
          ["<Down>"] = {
            function(cmp)
              if cmp.is_visible() then return cmp.select_next({ auto_insert = true }) end
              vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Down>", true, true, true), "n", true)
              return true
            end
          },
        }
      },
    }
  end,
}
