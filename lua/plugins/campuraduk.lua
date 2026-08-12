return {
  -- PLUGIN AUTOPAIRS
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {
      check_ts = true,
      ts_config = {
        lua = { "string", "source" },
        javascript = { "string", "template_string" },
        java = false,
      },
      fast_wrap = {
        map = "<M-e>",
      },
    },
  },

  -- PLUGIN CMDLINE
  {
    "folke/noice.nvim",
    event = "CmdlineEnter",
    dependencies = { "MunifTanjim/nui.nvim" },
    opts = {
      messages = { enabled = false },
      notify = { enabled = false },
      lsp = {
        progress = { enabled = false },
        hover = { enabled = false },
        signature = { enabled = false },
      },
      presets = {
        command_bar_cursor = {
          enabled = true,
          cursor_shape = "ver30",
        },
      },
    },
  },

  -- PLUGIN COMMENT
  {
    "numToStr/Comment.nvim",
    keys = {
      { "<leader>/", "<Plug>(comment_toggle_linewise_current)", desc = "Comment line" },
      { "<leader>/", "<Plug>(comment_toggle_linewise_visual)", mode = "v", desc = "Comment line" },
    },
    dependencies = { "JoosepAlviste/nvim-ts-context-commentstring" },
    config = function()
      local pre_hook = require("ts_context_commentstring.integrations.comment_nvim").create_pre_hook()
      require("Comment").setup({
        pre_hook = pre_hook,
      })
    end,
  },

  -- PLUGIN DEVICONS
  {
    'nvim-tree/nvim-web-devicons',
    lazy = true,
    opts = { default = true },
  },

  -- PLUGIN RAINBOW DELIMITER
  {
    "hiphish/rainbow-delimiters.nvim",
    event = "VeryLazy",
    config = function()
      local rb = require("rainbow-delimiters")
      vim.g.rainbow_delimiters = {
        strategy = {
          [""] = rb.strategy["global"],
          vim = rb.strategy["local"],
        },
        query = {
          [""] = "rainbow-delimiters",
        },
        priority = {
          [""] = 110,
          lua = 210,
        },
        blacklist = { "html", "tsx" },
      }
    end,
  },

  -- PLUGIN LUALINE
  {
    "nvim-lualine/lualine.nvim",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      local status, gettheme = pcall(require, "user.lualine_template")
      if not status then return end

      local theme_option = vim.g.lualine_theme_option
      local colors = gettheme.colors
      local bubbles_theme = gettheme.bubbles_theme(colors)

      if theme_option == "transparent" then
        bubbles_theme = gettheme.transparent(colors)
        theme_option = "square"
      end

      local theme = gettheme.get_layout(theme_option, bubbles_theme)
      require("lualine").setup(theme)
    end,
  },


  -- PLENARY (DEPENDENCY)

  { "nvim-lua/plenary.nvim", lazy = true },

  -- PLUGIN TREESITTER
  {
    "nvim-treesitter/nvim-treesitter",
    event = "VeryLazy",
    version = false,
    branch = "master",
    build = ":TSUpdate",
    cmd = { "TSInstall", "TSBufEnable", "TSBufDisable", "TSModuleInfo" },
    opts = {
      highlight = { enable = true },
      indent = { enable = true },
      ensure_installed = { "lua", "luadoc", "printf", "vim", "vimdoc", "python" },
      autopairs = { enable = true },
      incremental_selection = {
        enable = true,
        keymaps = {
          init_selection = "<CR>",
          node_incremental = "<CR>",
          scope_incremental = false,
          node_decremental = "<BS>",
        },
      },
    },
    config = function(_, opts)
      require("nvim-treesitter.configs").setup(opts)
    end,
  },

  -- PLUGIN ONEDARKPRO
  {
    "olimorris/onedarkpro.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      styles = {
        comments = "italic",
        keywords = "bold,italic",
        functions = "italic",
        conditionals = "italic",
        tags = "italic",
      },
      colors = {
        bg_statusline = "#282c34",
        onedark = {
          green = "#99c379",
          gray = "#8094b4",
          red = "#e06c75",
          purple = "#c678dd",
          yellow = "#e5c07a",
          blue = "#61afef",
          cyan = "#56b6c2",
          indentline = "#3b4261",
          float_bg = "#282c34",
        },
        onedark_dark = {
          bg_statusline = "#000",
        },
      },
      options = {
        cursorline = true,
        transparency = false,
        terminal_colors = true,
        caching = true,
        cache_path = vim.fn.stdpath("cache") .. "/onedarkpro",
      },
    },
    config = function(_, opts)
      require("onedarkpro").setup(opts)
      vim.cmd.colorscheme("onedark_dark")
    end,
  },
}
