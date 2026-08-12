local M = {}
local icons = require("user.icons")

if vim.g.lualine_theme_option == nil then vim.g.lualine_theme_option = "rounded" end
if vim.g.lualine_show_mode == nil then vim.g.lualine_show_mode = 0 end

local function reload_lualine()
  local status, lualine = pcall(require, "lualine")
  if status then
    local colors = M.colors
    local bubbles_theme = M.bubbles_theme(colors)
    local current_opt = vim.g.lualine_theme_option

    if current_opt == "transparent" then
      bubbles_theme = M.transparent(colors)
      current_opt = "square"
    end

    local theme = M.get_layout(current_opt, bubbles_theme)
    lualine.setup(theme)
  end
end

M.filetype = {
  "TelescopePrompt", "packer", "alpha", "dashboard", "NvimTree", "Outline",
  "DressingInput", "toggleterm", "lazy", "mason", "neo-tree", "startuptime",
  "crunner", "lspinfo", "mysql", "dbui", "dbout",
}

local hide_in_width = function()
  return vim.fn.winwidth(0) > 75
end

local getLeftSubstring = function(word, length)
  return #word > length and (string.sub(word, 1, length) .. "...") or word
end

local mode_map = { ["NORMAL"] = "N", ["INSERT"] = "I", ["VISUAL"] = "V", ["REPLACE"] = "R", ["COMMAND"] = "C", ["O-PENDING"] = "O" }

local format_mode = function(str)
  local current_mode = vim.g.lualine_show_mode
  if current_mode == 1 then return icons.ui.Neovim .. " " .. (mode_map[str] or str) end
  if current_mode == 2 then return icons.ui.Neovim end
  if current_mode == 3 then return (mode_map[str] or str) end
  if current_mode == 4 then return nil end
  return icons.ui.Neovim .. " " .. str
end

local create_mode_component = function(separator)
  return { "mode", padding = 1, separator = separator, fmt = format_mode }
end

local lsp_info = {
  function()
    local buf_ft = vim.bo[0].filetype
    local active_clients = vim.lsp.get_clients({ bufnr = 0 })
    if next(active_clients) == nil then return "LSPnya gak aktif bro" end

    local client_names = {}
    for i = 1, #active_clients do
      local client = active_clients[i]
      if client.config.filetypes and vim.fn.index(client.config.filetypes, buf_ft) ~= -1 then
        client_names[#client_names + 1] = client.name
        if client.name == "pylsp" and client.config.settings and client.config.settings.pylsp then
          local plugins = client.config.settings.pylsp.plugins
          if plugins then
            if plugins.pyflakes and plugins.pyflakes.enabled ~= false then client_names[#client_names + 1] = "pyflakes" end
            if plugins.flake8 and plugins.flake8.enabled == true then client_names[#client_names + 1] = "flake8" end
            if plugins.mypy and plugins.mypy.enabled == true then client_names[#client_names + 1] = "mypy" end
          end
        end
      end
    end

    if #client_names > 0 then
      if #client_names > 1 then
        local linters = {}
        for i = 2, #client_names do linters[#linters + 1] = client_names[i] end
        return client_names[1] .. " [" .. table.concat(linters, ", ") .. "]"
      end
      return client_names[1]
    end
    return "LSPnya gak aktif bro"
  end,
  icon = icons.ui.Gear .. "", padding = 1, cond = hide_in_width,
}

local diagnostics = {
  "diagnostics", sources = { "nvim_diagnostic" }, sections = { "error", "warn" },
  symbols = { error = icons.diagnostics.BoldError .. " ", warn = icons.diagnostics.BoldWarning .. " " },
  colored = true, update_in_insert = false, always_visible = false,
}

local diff = {
  "diff", colored = true,
  symbols = { added = icons.git.LineAdded .. " ", modified = icons.git.LineModified .. " ", removed = icons.git.LineRemoved .. " " },
  cond = hide_in_width,
}

local spaces = { function() return icons.ui.Tab .. " " .. vim.fn.shiftwidth() end, padding = 1 }

M.colors = {
  dark_bg     = "#12131a",
  dark_mid    = "#1f2335",
  text_bright = "#ffffff",
  text_dim    = "#6272a4",
  neon_cyan   = "#00f0ff",
  neon_green  = "#39ff14",
  neon_purple = "#bd00ff",
  neon_yellow = "#fffb00",
  neon_orange = "#ff5500",
  neon_red    = "#ff0055",
  none        = "none",
}

local has_devicons, devicons = pcall(require, "nvim-web-devicons")

local buffers = {
  "buffers",
  show_filename_only = true,
  hide_filename_extension = false,
  show_modified_status = true,
  mode = 0,
  use_mode_colors = false,
  buffers_color = {
    active = { fg = "#ecec00", bg = "#27423b", gui = "bold" },
    inactive = { fg = M.colors.text_dim, bg = M.colors.dark_bg },
  },
  filetype_names = {
    dashboard = icons.ui.Dashboard .. "Dashboard",
    mason = icons.misc.Package .. "Mason",
  },
  symbols = {
    modified = " ●",
    directory = "",
    alternate_file = "",
  },
  icons_enabled = false,
  fmt = function(name, context)
    local ext = vim.fn.fnamemodify(name, ":e")
    if has_devicons then
      local icon, _ = devicons.get_icon(name, ext, { default = true })
      if icon then
        return icon .. "  " .. name
      end
    end
    return name
  end,
}

M.bubbles_theme = function(colors)
  return {
    normal = {
      a = { fg = colors.dark_bg, bg = colors.neon_cyan, gui = "bold" },
      b = { fg = colors.neon_cyan, bg = colors.dark_mid },
      c = { fg = colors.text_bright, bg = colors.none },
      z = { fg = colors.text_bright, bg = colors.neon_red, gui = "bold" },
    },
    insert = {
      a = { fg = colors.dark_bg, bg = colors.neon_green, gui = "bold" },
      z = { fg = colors.text_bright, bg = colors.neon_red, gui = "bold" },
    },
    visual = {
      a = { fg = colors.text_bright, bg = "#0000cb", gui = "bold" },
      z = { fg = colors.text_bright, bg = colors.neon_red, gui = "bold" },
    },
    replace = {
      a = { fg = colors.dark_bg, bg = colors.neon_orange, gui = "bold" },
      z = { fg = colors.text_bright, bg = colors.neon_red, gui = "bold" },
    },
    command = {
      a = { fg = colors.dark_bg, bg = colors.neon_yellow, gui = "bold" },
      z = { fg = colors.text_bright, bg = colors.neon_red, gui = "bold" },
    },
    terminal = {
      a = { fg = colors.text_bright, bg = colors.neon_red, gui = "bold" },
      z = { fg = colors.text_bright, bg = colors.neon_red, gui = "bold" },
    },
    inactive = {
      a = { fg = colors.text_dim, bg = colors.none },
      b = { fg = colors.text_dim, bg = colors.none },
      c = { fg = colors.text_dim, bg = colors.none },
    },
  }
end

M.transparent = function(colors)
  return {
    normal   = { a = { fg = colors.neon_cyan, bg = colors.none }, b = { fg = colors.neon_yellow, bg = colors.none }, c = { fg = colors.text_bright, bg = colors.none } },
    insert   = { a = { fg = colors.neon_green, bg = colors.none }, b = { fg = colors.text_bright, bg = colors.none } },
    visual   = { a = { fg = colors.neon_purple, bg = colors.none }, b = { fg = colors.text_bright, bg = colors.none } },
    replace  = { a = { fg = colors.neon_orange, bg = colors.none }, b = { fg = colors.text_bright, bg = colors.none } },
    command  = { a = { fg = colors.neon_yellow, bg = colors.none }, b = { fg = colors.text_bright, bg = colors.none } },
    terminal = { a = { fg = colors.neon_red, bg = colors.none }, b = { fg = colors.text_bright, bg = colors.none } },
    inactive = { a = { fg = colors.text_dim, bg = colors.none }, b = { fg = colors.text_dim, bg = colors.none }, c = { fg = colors.text_dim, bg = colors.none } },
  }
end

local Kata1 = { function() return "  Free" end, color = function() return { fg = M.colors.neon_green, gui = "bold" } end }
local Kata2 = function() return "Palestine" end
local Aye = function() return "Komea's Course" end
local shapes_config = {
  rounded = {
    mode_sep = { left = " " }, comp_sep = { left = "", right = "" },
    sect_sep = { left = "", right = "" }, z_sep    = { right = " " }
  },
  roundedall = {
    mode_sep = { left = " ", right = "" }, comp_sep = { left = "", right = "" },
    sect_sep = { left = "", right = "" }, z_sep    = { right = " ", left = "" }
  },
  triangle = {
    mode_sep = { left = " ", right = "" }, comp_sep = { left = "", right = "" },
    sect_sep = { left = "", right = "" }, z_sep    = { right = " ", left = "" }
  },
  parallelogram = {
    mode_sep = { left = " ", right = "" }, comp_sep = { left = "", right = "" },
    sect_sep = { left = "", right = "" }, z_sep    = { right = " ", left = "" }
  },
  square = {
    mode_sep = { left = " " }, comp_sep = { left = "", right = "" },
    sect_sep = { left = "", right = "" }, z_sep    = { right = " " }
  }
}

M.get_layout = function(shape_name, colorscheme)
  local cfg = shapes_config[shape_name]
  if not cfg then return {} end

  return {
    options = {
      theme = colorscheme,
      component_separators = cfg.comp_sep,
      section_separators = cfg.sect_sep,
      disabled_filetypes = M.filetype,
      always_divide_middle = true,
    },
    sections = {
      lualine_a = { create_mode_component(cfg.mode_sep) },
      lualine_b = { Aye },
      lualine_c = { diff, lsp_info },
      lualine_x = { diagnostics, spaces, "filetype" },
      lualine_y = { Kata1 },
      lualine_z = { { Kata2, separator = cfg.z_sep, padding = 1 } },
    },
    inactive_sections = {
      lualine_a = { "filename" },
      lualine_z = { Kata2 },
    },
    tabline = { lualine_b = { buffers } },
    extensions = {},
  }
end

local save_path = vim.fn.stdpath("data") .. "/lualine_persistent_config.json"

local function simpan_setelan()
  local data = {
    theme_option = vim.g.lualine_theme_option,
    show_mode = vim.g.lualine_show_mode
  }
  local file = io.open(save_path, "w")
  if file then
    file:write(vim.json.encode(data))
    file:close()
  end
end

local function muat_setelan()
  local file = io.open(save_path, "r")
  if file then
    local konten = file:read("*all")
    file:close()
    local status, data = pcall(vim.json.decode, konten)
    if status and data then
      if data.theme_option then vim.g.lualine_theme_option = data.theme_option end
      if data.show_mode then vim.g.lualine_show_mode = data.show_mode end
      reload_lualine()
    end
  end
end

vim.schedule(function()
  muat_setelan()
end)

local function buat_popup_menu(judul, sub_judul, opsi, callback_pilihan)
  local width = 35
  local lines = { "  " .. sub_judul, string.rep("─", width) }

  for i = 1, #opsi do
    lines[#lines + 1] = "  • " .. opsi[i]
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
    title = " " .. judul .. " ",
    title_pos = "center",
  })

  vim.api.nvim_set_option_value("cursorline", true, { win = win })
  vim.api.nvim_buf_add_highlight(buf, -1, "FloatBorder", 1, 0, -1)
  vim.api.nvim_buf_add_highlight(buf, -1, "Comment", 0, 0, -1)

  local menu_start_line = 3
  vim.api.nvim_win_set_cursor(win, { menu_start_line, 0 })

  vim.api.nvim_create_autocmd("CursorMoved", {
    buffer = buf,
    callback = function()
      if vim.api.nvim_win_is_valid(win) then
        local cursor = vim.api.nvim_win_get_cursor(win)
        if cursor[1] < menu_start_line then
          vim.api.nvim_win_set_cursor(win, { menu_start_line, 0 })
        end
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
    local indeks_pilihan = cursor[1] - menu_start_line + 1
    local hasil = opsi[indeks_pilihan]
    close_win()
    if hasil then callback_pilihan(hasil) end
  end, { buffer = buf, silent = true })

  vim.keymap.set("n", "<Esc>", close_win, { buffer = buf, silent = true })
  vim.keymap.set("n", "q", close_win, { buffer = buf, silent = true })
end

local function popup_pilih_tema()
  local opsi_tema = { "rounded", "roundedall", "square", "triangle", "parallelogram", "transparent", "default" }
  buat_popup_menu("Komea's Course", "mo pilih tema yang mana?", opsi_tema, function(pilihan)
    vim.g.lualine_theme_option = pilihan
    reload_lualine()
    simpan_setelan()
    vim.notify("Tema diubah ke: " .. pilihan, vim.log.levels.INFO)
  end)
end

local function popup_pilih_mode()
  local opsi_mode = { "0: Full", "1: Initial + Logo", "2: Logo Only", "3: Initial Only", "4: Off" }
  buat_popup_menu("Komea's Course", "mo pilih mode yang mana?", opsi_mode, function(pilihan)
    local mode_num = tonumber(string.sub(pilihan, 1, 1))
    vim.g.lualine_show_mode = mode_num
    reload_lualine()
    simpan_setelan()
    vim.notify("Mode diubah ke: " .. pilihan, vim.log.levels.INFO)
  end)
end

vim.api.nvim_create_user_command("LualinePopupTema", popup_pilih_tema, {})
vim.api.nvim_create_user_command("LualinePopupMode", popup_pilih_mode, {})

vim.keymap.set("n", "<leader>vt", "<cmd>LualinePopupTema<cr>", { desc = "Tema Lualine" })
vim.keymap.set("n", "<leader>vm", "<cmd>LualinePopupMode<cr>", { desc = "Mode Lualine" })

vim.schedule(function()
  local status_wk, wk = pcall(require, "which-key")
  if status_wk then
    wk.add({ { "<leader>v", group = " Visual Lualine" } })
  end
end)

return M
