local M = {}

local api = vim.api

function M.buka_cheatsheet_oki()
    local raw_content = {
        "",
        " Mode: n => normal | i => insert | v => visual | x => visual block ",
        "",
        " [ COPAS ] ",
        " copy |nixv | Ctrl + c ",
        " paste |nixv | Ctrl + v ",
        " copas baris ke bawah | nixv | Shift + ↓ ",
        " copas baris ke atas | nixv | Shift + ↑ ",
        " copas blok baris ke bawah | x | Shift + ↓ ",
        " copas blok baris ke atas | x | Shift + ↑ ",
        "",
        " [ PINDAH TEKS ] ",
        " pindah teks ke bawah | ni | Alt + ↓ ",
        " pindah blok baris teks ke bawah | x | Alt + ↓ ",
        " pindah teks ke atas | ni | Alt + ↑ ",
        " pindah blok baris teks ke atas | x | Alt + ↑ ",
        "",
        " [ UMUM ] ",
        " simpan file | n | Ctrl + s ",
        " simpan file tanpa format | n | Ctrl + f ",
        " tutup neovim | n | q ",
        " undo | n | Ctrl + z ",
        "buka cmdline | n | . ",
        "",
        " [ SPLIT WINDOW ] ",
        " menaikkan tinggi window | n | Ctrl + ↑ ",
        " menurunkan tinggi window | n | Ctrl + ↓ ",
        " menaikkan lebar window | n | Ctrl + → ",
        " menurunkan lebar window | n | Ctrl + ← ",
        " pindah ke window kiri | n | Ctrl + h ",
        " pindah ke window kanan | n | Ctrl + l ",
        " pindah ke window atas | n | Ctrl + k ",
        " pindah ke window bawah | n | Ctrl + j ",
        "",
        " [ BUFFER ] ",
        " ke buffer selanjutnya | n | Shift + l ",
        " ke buffer selanjutnya | n | Shift + → ",
        " ke buffer sebelumnya | n | Shift + h ",
        " ke buffer sebelumnya | n | Shift + ← ",
        "",
        " [ KOMEN BARIS ] ",
        " komen baris atau blok baris | nx | Spasi + / ",
        " komen baris atau blok baris | nix | Ctrl + x ",
        "",
        " [ INDENTASI ] ",
        " indentasi (blok baris) ke kiri | n | < ",
        " indentasi (blok baris) ke kanan | n | > ",
        "",
        " [ NAVIGASI ] ",
        " pindah kursor bbrp huruf ke kiri | n | h (contoh 17h) ",
        " pindah kursor bbrp baris ke bawah | n | j (contoh 9j) ",
        " pindah kursor bbrp baris ke atas | n | k (contoh 25k) ",
        " pindah kursor bbrp huruf ke kanan | n | l (contoh 48l) ",
        " pindah kursor ke awal baris | n | 0 atau Shift + Home ",
        " pindah kursor ke akhir baris | n | $ atau Shift + End ",
        " pindah kursor ke awal file | n | gg atau Ctrl + Home ",
        " pindah kursor ke akhir file | n | G atau Ctrl + End ",
        " pindah kursor ke baris tertentu | n | : (contoh :35) ",
        " scroll 1/2 layar ke atas | n | Ctrl + u ",
        " scroll 1/2 layar ke bawah | n | Ctrl + d ",
        " scroll 1/2 layar ke atas | n | Ctrl + b ",
        " scroll 1/2 layar ke bawah | n | Ctrl + f ",
        "",
        " [ PENGHAPUSAN ] ",
        " menghapus huruf setelah kursor | n | x ",
        " menghapus sekian baris | n | dd (contoh 15dd) ",
        " menghapus 1 kata dari kursor | n | diw ",
        " hapus kursor hingga akhir baris | n | Shift + d ",
        " hapus kalimat di antara tanda {} | n | di{ ",
        " hapus kalimat & tanda {} | n | da{ ",
        " hapus kalimat di antara tag <> | n | dit ",
        "",
        " [ PENCARIAN ] ",
        " cari keymap di contekan | n | / ",
        " mencari kata ke bawah | n | / ",
        " mencari kata ke atas | n | ? ",
        " Pencarian berikutnya | n | n ",
        " Pencarian sebelumnya | n | N ",
        " Pencarian berikutnya (kursor) | n | * ",
        " Pencarian sebelumnya (kursor) | n | # ",
        " Pencarian dari awal file | n | ggn ",
        " Pencarian dari akhir file | n | GN ",
        "",
        " [ MENGGANTI KATA ] ",
        " ganti 'ini' jadi 'itu' (1 baris) | n | :s/ini/itu/g ",
        " ganti semua 'ini' jadi 'itu' | n | :%s/ini/itu/g ",
        " ganti semua dengan konfirmasi | n | :%s/ini/itu/gc ",
        "",
        " [ MENGUBAH MODE NEOVIM ] ",
        " mode normal | n | Esc ",
        " mode command | n | : atau ; ",
        " mode visual | n | v ",
        " mode visual seleksi 1 baris | n | Shift + v ",
        " mode insert ke kiri kursor | n | i ",
        " mode insert ke kanan kursor | n | a ",
        " mode insert ke baris bawah | n | o ",
        " mode insert ke awal baris | n | Shift + i ",
        " mode insert ke akhir baris | n | Shift + a ",
        "",
        " [ ERROR ] ",
        " melompat ke error sebelumnya | n | [ + d",
        " melompat ke error selanjutnya | n | ] + d",
        " buka daftar error | n | Ctrl + d",
        " tutup daftar error | n | Ctrl + a",
        "",
        " [ DEBUG ] ",
        " toggle breakpoint | n | Ctrl + 1 ",
        " start / continue debugging | n | Ctrl + 2 ",
        " step over (next line) | n | Ctrl + 3 ",
        " step into | n | Ctrl + 4 ",
        " step out | n | Ctrl + 5 ",
        " ngapus breakpoint | n | Ctrl + 6 ",
        " nutup DAP UI | n | Ctrl + 7 ",
        "",
        " [ SELEKSI ] ",
        " seleksi 1 baris |n | enter 2 kali ",
        " seleksi 1 blok kode |n | enter ",
        ""
    }

    local max_col1 = 0
    local max_col2 = 0
    local parsed_lines = {}

    for i = 1, #raw_content do
        local line = raw_content[i]
        if line:find("|") and not line:find("Mode:") then
            local parts = {}
            for part in string.gmatch(line, "[^|]+") do
                parts[#parts + 1] = vim.trim(part)
            end
            if #parts >= 3 then
                max_col1 = math.max(max_col1, vim.fn.strdisplaywidth(parts[1]))
                max_col2 = math.max(max_col2, vim.fn.strdisplaywidth(parts[2]))
                parsed_lines[#parsed_lines + 1] = parts
            else
                parsed_lines[#parsed_lines + 1] = line
            end
        else
            parsed_lines[#parsed_lines + 1] = line
        end
    end

    local content = {}
    local max_line_width = 0

    for i = 1, #parsed_lines do
        local entry = parsed_lines[i]
        if type(entry) == "table" then
            local col1 = entry[1] .. string.rep(" ", max_col1 - vim.fn.strdisplaywidth(entry[1]))
            local col2 = entry[2] .. string.rep(" ", max_col2 - vim.fn.strdisplaywidth(entry[2]))
            local formatted_line = string.format(" %s  │  %s  │  %s ", col1, col2, entry[3])
            content[#content + 1] = formatted_line
            max_line_width = math.max(max_line_width, vim.fn.strdisplaywidth(formatted_line))
        else
            content[#content + 1] = entry
            max_line_width = math.max(max_line_width, vim.fn.strdisplaywidth(entry))
        end
    end

    vim.schedule(function()
        api.nvim_set_hl(0, "BG_Biru",   { fg = "#000000", bg = "#7aa2f7", bold = true })
        api.nvim_set_hl(0, "BG_Hijau",  { fg = "#000000", bg = "#73daca", bold = true })
        api.nvim_set_hl(0, "BG_Ungu",   { fg = "#000000", bg = "#bb9af7", bold = true })
        api.nvim_set_hl(0, "BG_Merah",  { fg = "#000000", bg = "#f7768e", bold = true })
        api.nvim_set_hl(0, "BG_Oranye", { fg = "#000000", bg = "#ff9e64", bold = true })
        api.nvim_set_hl(0, "BG_Cyan",   { fg = "#000000", bg = "#2ac3de", bold = true })
    end)

    local bg_labels = { "BG_Biru", "BG_Hijau", "BG_Ungu", "BG_Merah", "BG_Oranye", "BG_Cyan" }
    local bg_idx = 1

    local buf = api.nvim_create_buf(false, true)
    api.nvim_buf_set_lines(buf, 0, -1, false, content)

    local width = max_line_width + 2
    local height = 32
    local win = api.nvim_open_win(buf, true, {
        relative = "editor", width = width, height = height,
        row = (vim.o.lines - height) / 2, col = (vim.o.columns - width) / 2,
        style = "minimal", border = "rounded",
        title = " Contekan Oki Ganteng (Cari: / | Lanjut: n) ", title_pos = "center",
    })

    for i = 1, #content do
        local line = content[i]
        local s, e = line:find("%[.-%]")
        if s and e then
            api.nvim_buf_add_highlight(buf, -1, bg_labels[bg_idx], i - 1, s - 1, e)
            bg_idx = (bg_idx % #bg_labels) + 1
        end
    end

    api.nvim_set_option_value("modifiable", false, { buf = buf })

    local last_query = ""

    local function cari(query)
        if not query or query == "" then return end
        last_query = query
        local lines = api.nvim_buf_get_lines(buf, 0, -1, false)
        local curr_row = api.nvim_win_get_cursor(win)[1]

        local q_lower = query:lower()

        for i = curr_row + 1, #lines do
            if lines[i]:lower():find(q_lower, 1, true) then
                api.nvim_win_set_cursor(win, { i, 0 })
                return
            end
        end

        for i = 1, curr_row do
            if lines[i]:lower():find(q_lower, 1, true) then
                api.nvim_win_set_cursor(win, { i, 0 })
                return
            end
        end
        print("Data '" .. query .. "' tidak ditemukan lagi!")
    end

    local opts = { buffer = buf, silent = true }

    vim.keymap.set("n", "/", function()
        vim.ui.input({ prompt = "🔍 Cari: " }, function(input)
            if input and input ~= "" then
                api.nvim_win_set_cursor(win, { 1, 0 })
                cari(input)
            end
        end)
    end, opts)

    vim.keymap.set("n", "n", function()
        if last_query ~= "" then
            cari(last_query)
        else
            print("Belum ada kata yang dicari!")
        end
    end, opts)

    local function tutup_pop_up()
        if api.nvim_win_is_valid(win) then
            api.nvim_win_close(win, true)
        end
    end

    vim.keymap.set("n", "q", tutup_pop_up, opts)
    vim.keymap.set("n", "<Esc>", tutup_pop_up, opts)
end

vim.keymap.set("n", "<leader>c", M.buka_cheatsheet_oki, { desc = "Contekan Oki Ganteng" })

return M
