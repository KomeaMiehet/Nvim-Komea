return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,

  init = function()
    vim.schedule(function()
      local function set_snacks_colors()
        vim.api.nvim_set_hl(0, "SnacksPickerDirectory", { fg = "#ffaa00", bold = true })
        vim.api.nvim_set_hl(0, "Directory", { fg = "#ffaa00" })
        vim.api.nvim_set_hl(0, "SnacksPickerTree", { fg = "#336598" })
      end

      set_snacks_colors()

      vim.api.nvim_create_autocmd("ColorScheme", {
        callback = set_snacks_colors,
      })
    end)

    vim.api.nvim_create_autocmd("User", {
      pattern = "VeryLazy",
      callback = function()
        _G.dd = function(...)
          Snacks.debug.inspect(...)
        end
        _G.bt = function()
          Snacks.debug.backtrace()
        end
        vim.print = _G.dd
      end,
    })
  end,

  ---@type snacks.Config
  opts = {
    quickfile = { enabled = true },
    bigfile = { enabled = true },
    notifier = { enabled = false },
    dim = { enabled = true },
    image = { enabled = true },
    indent = { enabled = true },
    input = { enabled = true },
    scroll = { enabled = true },
    zen = {
      enabled = true,
      toggles = {
        ufo = true, dim = true, git_signs = false, diagnostics = false,
        line_number = false, relative_number = false, signcolumn = "no", indent = false,
      },
    },
    styles = {
      notification = {
        wo = { wrap = true },
      },
    },

    picker = {
      sources = {
        explorer = {
          auto_close = true,
          layout = {
            cycle = true,
            preview = true,
            layout = {
              box = "horizontal",
              position = "float",
              width = 100,
              height = 0.7,
              border = "rounded",
              {
                box = "vertical",
                width = 40,
                { win = "input", height = 1, title = "{title} {live} {flags}", border = "rounded" },
                { win = "list", border = "none" },
              },
              { win = "preview", title = "{preview}", border = "left" },
            },
          },
          tree = {
            vertical = "│",
            middle = "├─",
            last = "└─",
          },
        },
      },
    },
      dashboard = {
        wo = {
          laststatus = 0,
          showtabline = 0,
        },
        preset = {
          keys = {
            { icon = " ", key = "b", desc = "Buat File", action = ":ene | startinsert" },
            { icon = " ", key = "r", desc = "File Terkini", action = ":lua Snacks.dashboard.pick('oldfiles')" },
            { icon = " ", key = "f", desc = "Nyari File", action = ":lua Snacks.dashboard.pick('files')" },
            { icon = " ", key = "t", desc = "Nyari Text", action = ":lua Snacks.dashboard.pick('live_grep')" },
            { icon = "💤", key = "l", desc = "Lazy", action = ":Lazy", enabled = package.loaded.lazy ~= nil },
            { icon = " ", key = "q", desc = "Udahan ahhh", action = ":qa" },
          },
        },
        sections = {
          { text = { [[             ▄ ▄                     ]], hl = "SnacksDashboardHeader" }, align = "center" },
          { text = { [[         ▄   ▄▄▄     ▄ ▄▄▄ ▄ ▄       ]], hl = "SnacksDashboardHeader" }, align = "center" },
          { text = { [[         █ ▄ █▄█ ▄▄▄ █ █▄█ █ █       ]], hl = "SnacksDashboardHeader" }, align = "center" },
          { text = { [[      ▄▄ █▄█▄▄▄█ █▄█▄█▄▄█▄▄█ █       ]], hl = "SnacksDashboardHeader" }, align = "center" },
          { text = { [[    ▄ █▄▄█ ▄ ▄▄ ▄█ ▄▄▄▄▄▄▄▄▄▄▄▄▄▄    ]], hl = "SnacksDashboardHeader" }, align = "center" },
          { text = { [[    █▄▄▄▄ ▄▄▄ █ ▄ ▄▄▄ ▄ ▄▄▄ ▄ ▄ █ ▄  ]], hl = "SnacksDashboardHeader" }, align = "center" },
          { text = { [[  ▄ █ █▄█ █▄█ █ █ █▄█ █ █▄█ ▄▄▄ █ █  ]], hl = "SnacksDashboardHeader" }, align = "center" },
          { text = { [[  █▄█ ▄ █▄▄█▄▄█ █ ▄▄█ █ ▄ █ █▄█▄█ █  ]], hl = "SnacksDashboardHeader" }, align = "center" },
          { text = { [[      █▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄█ █▄█▄▄▄█      ]], hl = "SnacksDashboardHeader" }, align = "center" },
          { text = { [[]] }, align = "center" },
          { text = { [[  BERILMU SEBELUM BERKATA & BERAMAL  ]], hl = "SnacksDashboardHeader" }, align = "center" },
          { padding = 1 },
          { section = "keys", gap = 1, padding = 1 },
          { section = "startup" },
        },
      },
  },
}
