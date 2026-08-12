local api = vim.api

-- Grup utama untuk menyatukan autocommand umum agar hemat baris kode
local general_group = api.nvim_create_augroup("_general_settings", { clear = true })

-- Pengaturan FileType (Git, Markdown, QuickFix, CheckHealth)
api.nvim_create_autocmd("FileType", {
  group = general_group,
  pattern = "qf",
  callback = function()
    vim.bo.buflisted = false
  end,
})

api.nvim_create_autocmd("FileType", {
  group = general_group,
  pattern = { "gitcommit", "markdown" },
  callback = function()
    local wo = vim.wo
    wo.wrap = true
    wo.spell = true
  end,
})

api.nvim_create_autocmd("FileType", {
  group = general_group,
  pattern = "checkhealth",
  callback = function(args)
    local wo = vim.wo
    wo.number = false
    wo.relativenumber = false
    vim.cmd("startinsert")
    vim.keymap.set("n", "<C-c>", "i<C-c>", { buffer = args.buf, noremap = true, silent = true })
  end,
})

-- Auto Resize Jendela Neovim
api.nvim_create_autocmd("VimResized", {
  group = general_group,
  callback = function()
    vim.cmd("tabdo wincmd =")
  end,
})

-- Konfigurasi Khusus Buffer Terminal
api.nvim_create_autocmd("TermOpen", {
  group = general_group,
  callback = function()
    local wo = vim.wo
    wo.number = false
    wo.relativenumber = false
    wo.signcolumn = "no"
    vim.cmd("startinsert")
  end,
})

-- Otomatis Membuat Folder/Direktori Baru jika Belum Ada Saat Simpan File
api.nvim_create_autocmd("BufWritePre", {
  group = api.nvim_create_augroup("AutoCreateDir", { clear = true }),
  callback = function(ctx)
    if vim.bo[ctx.buf].buftype == "" and not ctx.file:match("^%w+://") then
      local dir = vim.fn.fnamemodify(ctx.file, ":h")
      if vim.fn.isdirectory(dir) == 0 then
        vim.fn.mkdir(dir, "p")
      end
    end
  end,
})

-- Highlight Visual Teks Saat Melakukan Copy (Yank)
api.nvim_create_autocmd("TextYankPost", {
  group = general_group,
  callback = function()
    vim.highlight.on_yank({ higroup = "YankHighlight", timeout = 150 })
  end,
})

-- Penjadwalan asinkronus warna YankHighlight
vim.schedule(function()
  api.nvim_set_hl(0, "YankHighlight", { bg = "#0000CB", fg = "#F3F3F3" })
end)

-- Otomatis Kembali ke Posisi Kursor Terakhir Saat Membuka File
api.nvim_create_autocmd("BufReadPost", {
  group = general_group,
  callback = function(args)
    local mark = api.nvim_buf_get_mark(args.buf, '"')
    if mark[1] > 0 and mark[1] <= api.nvim_buf_line_count(args.buf) then
      pcall(api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- Fitur Interaktif untuk Menghapus Parser Treesitter yang Terpasang
api.nvim_create_user_command("TSIsInstalled", function()
  local parsers = require("nvim-treesitter.info").installed_parsers()
  table.sort(parsers)
  local choices, lookup = {}, {}

  -- Menggunakan loop numerik standar LuaJIT
  for i = 1, #parsers do
    local parser = parsers[i]
    local label = "[✓] " .. parser
    choices[#choices + 1] = label
    lookup[label] = parser
  end

  vim.ui.select(choices, { prompt = "Uninstall Treesitter" }, function(choice)
    if choice and lookup[choice] then
      vim.cmd("TSUninstall " .. lookup[choice])
    end
  end)
end, {})

-- Mematikan Kombinasi Tombol Mouse CTRL+SHIFT agar Tidak Mengganggu
local nop_opts = { noremap = true, silent = true }
local mouse_keys = { "<C-S-LeftMouse>", "<C-S-LeftDrag>", "<C-S-LeftRelease>" }
for i = 1, #mouse_keys do
  vim.keymap.set("", mouse_keys[i], "<Nop>", nop_opts)
end

api.nvim_create_autocmd("ExitPre", {
  group = api.nvim_create_augroup("ExitCursor", { clear = true }),
  callback = function()
    vim.opt.guicursor = "a:ver25-blinkwait300-blinkoff300-blinkon300"
  end,
})

-- Pengaturan Pelengkap Menu Command-line
vim.opt.wildmenu = true
vim.opt.wildmode = "longest:full,full"
vim.opt.wildignore:append({ "*.o", "*.obj", "*.pyc", "*.class", "*.jar" })

-- Nilai alokasi memori internal diturunkan ke batas wajar
vim.opt.redrawtime = 1500
vim.opt.maxmempattern = 5000
