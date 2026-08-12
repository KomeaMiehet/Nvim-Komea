local keymap = vim.keymap.set

local function map(mode, lhs, rhs, desc)
	keymap(mode, lhs, rhs, { noremap = true, silent = true, desc = desc })
end

local function tutup_sebelah_kiri()
	local current = vim.api.nvim_get_current_buf()
	local bufs = vim.api.nvim_list_bufs()
	for i = 1, #bufs do
		local buf = bufs[i]
		if buf < current and vim.api.nvim_buf_is_valid(buf) and vim.bo[buf].buflisted then
			vim.cmd("silent! bd " .. buf)
		end
	end
end

local function tutup_sebelah_kanan()
	local current = vim.api.nvim_get_current_buf()
	local bufs = vim.api.nvim_list_bufs()
	for i = 1, #bufs do
		local buf = bufs[i]
		if buf > current and vim.api.nvim_buf_is_valid(buf) and vim.bo[buf].buflisted then
			vim.cmd("silent! bd " .. buf)
		end
	end
end

-- PEMETAAN MULTI-MODE
local multi_modes = { "i", "v", "n", "x" }
for i = 1, #multi_modes do
	local mode = multi_modes[i]
	map(mode, "<S-Down>", "<cmd>t.<cr>", "Duplikat baris ke bawah")
	map(mode, "<S-Up>", "<cmd>t -1<cr>", "Duplikat baris ke atas")
	map(mode, "<C-s>", "<cmd>silent! w<cr>", "Simpan file")
end

-- MODE VISUAL BLOCK (x)
map("x", "<S-Down>", ":'<,'>t'><cr>", "Duplikat blok ke bawah")
map("x", "<S-Up>", ":'<,'>t-1<cr>", "Duplikat blok ke atas")
map("x", "<A-Down>", ":move '>+1<CR>gv-gv", "Pindah teks ke bawah")
map("x", "<A-Up>", ":move '<-2<CR>gv-gv", "Pindah teks ke atas")

-- MODE NORMAL & INSERT (n, i)
local ni_modes = { "n", "i" }
for i = 1, #ni_modes do
	local mode = ni_modes[i]
	map(mode, "<M-Down>", "<cmd>m+<cr>", "Pindah teks ke bawah")
	map(mode, "<M-Up>", "<cmd>m-2<cr>", "Pindah teks ke atas")
	map(mode, "<c-a>", "<esc>gg0v$G", "Seleksi semua")
end

-- MANAJEMEN CLIPBOARD SISTEM
map({ "n", "v", "x" }, "<c-c>", '"+y', "Salin ke clipboard sistem")
map({ "n", "v", "x" }, "<c-v>", '"+P', "Tempel dari clipboard sistem")
map("i", "<c-v>", "<esc>pa<Left>", "Tempel di mode insert")

-- UNDO MULTI-MODE
map({ "n", "x", "v", "i" }, "<c-z>", "<esc><cmd>undo<CR>", "Urungkan perubahan")

-- FITUR KOMENTAR
map("x", "<C-x>", "gc", "Komentar blok visual")
map("n", "<C-x>", "gcc", "Komentar satu baris")
map("i", "<C-x>", "<esc>gccA", "Komentar baris dari mode insert")

-- NAVIGASI WINDOW & BUFFER
map("n", "q", "<cmd>q!<cr>", "Keluar paksa")
map("n", "<c-h>", "<C-w>h", "Pindah jendela kiri")
map("n", "<c-j>", "<C-w>j", "Pindah jendela bawah")
map("n", "<c-k>", "<C-w>k", "Pindah jendela atas")
map("n", "<c-l>", "<C-w>l", "Pindah jendela kanan")

map("n", "<S-l>", "<cmd>bnext<CR>", "Buffer berikutnya")
map("n", "<S-Right>", "<cmd>bnext<CR>", "Buffer berikutnya")
map("n", "<S-h>", "<cmd>bprevious<CR>", "Buffer sebelumnya")
map("n", "<S-Left>", "<cmd>bprevious<CR>", "Buffer sebelumnya")

-- UTILITAS & AKSESIBILITAS
map("i", "jk", "<ESC>", "Kembali ke mode normal")
map("v", "<", "<gv", "Geser indentasi kiri")
map("v", ">", ">gv", "Geser indentasi kanan")

-- Window Resizing
map("n", "<C-Up>", "<cmd>resize +2<CR>", "Tambah tinggi jendela")
map("n", "<C-Down>", "<cmd>resize -2<CR>", "Kurangi tinggi jendela")
map("n", "<C-Left>", "<cmd>vertical resize -2<CR>", "Kurangi lebar jendela")
map("n", "<C-Right>", "<cmd>vertical resize +2<CR>", "Tambah lebar jendela")

-- Perintah CMD & Simpan Tanpa Auto-format
keymap("n", ".", ":", { desc = "masuk mode cmd" })
map("n", "<C-f>", "<cmd>noa w<CR>", "Simpan tanpa autocmd")

-- Diagnostics / Quickfix List
map("n", "<C-d>", vim.diagnostic.setqflist, "Buka daftar error")
map("n", "<C-e>", "<cmd>cclose<CR>", "Tutup daftar error")

-- SHORTCUT UNTUK MEMANGGIL FUNGSI BUFFER DI ATAS
map("n", "<leader>bl", tutup_sebelah_kiri, "Tutup buffer sebelah kiri")
map("n", "<leader>br", tutup_sebelah_kanan, "Tutup buffer sebelah kanan")
