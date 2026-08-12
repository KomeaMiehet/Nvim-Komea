# Nvim-Komea

**Nvim-Komea** adalah konfigurasi [Neovim](https://neovim.io/) yang dirancang secara khusus untuk **pemrograman Python** dengan fokus utama pada **performa, efisiensi, dan kecepatan startup**.

Konfigurasi ini dibuat dengan mempertimbangkan penggunaan pada perangkat dengan spesifikasi rendah (*low-end*) tapi proses startup Neovim tetap ringan dan cepat. Meskipun mengutamakan performa, Nvim-Komea tetap menyediakan berbagai fitur yang dibutuhkan untuk membangun workflow Python yang dibutuhkan.

Repositori ini juga berfungsi sebagai **dokumentasi sekaligus backup konfigurasi pribadi**, sehingga lingkungan kerja Neovim dapat dipulihkan dengan cepat pada perangkat lain menggunakan Git.

> 🐍 **Nvim-Komea difokuskan untuk Python.**
>
> Beberapa konfigurasi dan dependency untuk bahasa pemrograman lain sengaja tidak diaktifkan untuk menjaga penggunaan resource dan mempercepat *startup time*.

---

## ⚡ Fitur Utama

### 🚀 Ringan dan Efisien

Pemilihan plugin dan konfigurasi dilakukan secara selektif untuk menjaga penggunaan resource tetap rendah. Tujuannya adalah menghasilkan lingkungan kerja yang:

- Ringan
- Responsif
- Hemat resource
- Cepat ketika startup
- Tetap memiliki fitur yang dibutuhkan untuk Python

---

### ⚡ Blink.cmp

Nvim-Komea menggunakan [blink.cmp](https://github.com/Saghen/blink.cmp) sebagai mesin autocomplete.

Blink.cmp digunakan untuk menyediakan pengalaman autocomplete yang cepat dan responsif ketika menulis kode Python.

---

### ▶️ Code Runner

Nvim-Komea menyediakan integrasi **Code Runner** sehingga program Python dapat dijalankan langsung dari dalam Neovim. Output program dapat ditampilkan menggunakan beberapa mode tampilan, seperti:

- **Floating Window**
- **Tab**

Pengguna dapat mengganti mode tersebut sesuai kebutuhan tanpa perlu mengubah konfigurasi secara manual.

---

### 🐞 Debugging dengan DAP

Nvim-Komea menggunakan ekosistem **Debug Adapter Protocol (DAP)** untuk menyediakan fitur debugging Python langsung dari dalam Neovim.

---

### 🎨 Mode dan Tema Lualine

Nvim-Komea menyediakan menu untuk mengganti **mode dan tema Lualine** secara langsung dari dalam Neovim.

Dengan fitur ini, pengguna dapat menyesuaikan tampilan statusline tanpa harus mengedit file konfigurasi secara manual.

---

### ✨ Autocomplete Class & Function

Nvim-Komea menyediakan fitur untuk membantu membuat tanda kurung secara otomatis ketika memilih autocomplete tertentu.
Sebagai contoh, ketika mengetik:

```text
str
```

kemudian memilih autocomplete, terbentuk tanda kurung dan kursor berada di tengah tanda kurung secara otomatis dan hasilnya dapat menjadi:

```text
str(|)
```

Hal yang sama dapat membantu ketika menggunakan berbagai class/function lainnya. Dengan demikian, pengguna tidak perlu mengetik tanda kurung secara manual.

---

### ⚡ Startup Time yang Cepat

Kecepatan startup merupakan salah satu fokus utama Nvim-Komea.

Konfigurasi dibuat seoptimal mungkin untuk menghindari *bottleneck* yang dapat menyebabkan Neovim membutuhkan waktu lama ketika pertama kali dijalankan.

> **Fast startup, low overhead, focused workflow. ⚡**

---

### 📖 Interactive Cheatsheet

Nvim-Komea menyediakan **dua mode cheatsheet**.

#### 1. Which-Key

Tekan:

```text
Space
```

untuk menampilkan shortcut yang menggunakan `Space` sebagai *leader key*. Shortcut tersebut ditampilkan menggunakan plugin `which-key`.

#### 2. Shortcut Cheatsheet (tanpa plugin)

Tekan:

```text
Space + C
```

untuk menampilkan shortcut yang **tidak diawali dengan tombol Space**. Contohnya:

```text
Ctrl + S
Ctrl + 1
Ctrl + 2
dan lain-lain
```

Shortcut tersebut ditampilkan dalam sebuah **floating window**. Mode ini juga dilengkapi dengan **fitur pencarian**, sehingga pengguna:

> **TIDAK PERLU REPOT** scrolling untuk mencari shortcut yang diinginkan.

---

## 📋 Persyaratan Sistem

Sebelum menggunakan Nvim-Komea, pastikan sistem Anda telah memiliki beberapa dependency dasar.

| Dependency | Kegunaan |
|---|---|
| **Neovim V0.12+** | Editor utama |
| **Git** | Mengambil repository dan plugin |
| **Python 3** | Runtime Python |
| **Gcc / Clang** | Kompilasi dependency tertentu |
| **Make** | Build dependency tertentu |
| **Unzip dan Tar** | Ekstraksi package |
| **Ripgrep** | Pencarian file |
| **Cargo / Rust** | Build dependency tertentu |
| **Nerd Font** | Ikon dan tampilan UI |
| **Curl / Wget** | Mendownload file |
| **Nodejs** | LSP yang berbasis nodejs seperti pyright |

### Dependency khusus Python

| Tool | Fungsi | Instalasi |
|---|---|---|
| **Pylsp** | Python Language Server | Mason |
| **Ruff** | Linter & Formatter | Mason |
| **debugpy** | Python Debugger | Package sistem / Python |

> ⚠️ **Penting:** Pylsp dan Ruff **tidak diinstal secara otomatis oleh konfigurasi**. Setelah Nvim-Komea berhasil dijalankan, keduanya harus diinstal **secara manual melalui Mason**.

---

Instruksi instalasi di bawah ini mencakup distribusi Linux berbasis Debian/Ubuntu, CachyOS/Arch Linux, serta Windows.

> **Catatan:** Nvim-Komea difokuskan untuk workflow Python. Dependency dan konfigurasi untuk bahasa lain tidak menjadi bagian dari instalasi utama.

# 🐧 Instalasi Dependency Linux

Bagian ini menjelaskan dependency dasar yang diperlukan sebelum menjalankan Nvim-Komea pada Linux.

## Ubuntu / Debian

Perbarui daftar package terlebih dahulu:

```bash
sudo apt update
```

Kemudian install dependency dasar:

```bash
sudo apt install build-essential git gcc g++ make unzip ripgrep cargo python3-pip curl nodejs neovim tar
```

> **Catatan:** Mason dapat menggunakan beberapa utility eksternal seperti Git, `curl`/`wget`, `unzip`, dan tool archive lainnya ketika menginstal package. Dependency yang diperlukan dapat berbeda tergantung package Mason yang digunakan. Anda dapat menjalankan `:checkhealth mason` di Neovim untuk memeriksa kondisi sistem.

---

## 🐧 CachyOS / Arch Linux

Untuk pengguna **CachyOS** atau distribusi berbasis Arch Linux, install dependency dasar menggunakan `pacman`:

```bash
sudo pacman -Syu --needed git base-devel unzip ripgrep-all gcc make rust curl nodejs neovim tar
```

Package `base-devel` digunakan untuk menyediakan berbagai tool build yang umum digunakan pada lingkungan Arch Linux.

---

## 🐞 Instalasi debugpy pada CachyOS / Arch Linux

Untuk konfigurasi Nvim-Komea, `debugpy` digunakan sebagai debugger Python. Pada CachyOS/Arch Linux, `debugpy` dapat dipasang melalui repository sistem:

```bash
sudo pacman -S python-debugpy
```

---

# 🪟 Instalasi Dependency Windows

Untuk Windows, Nvim-Komea merekomendasikan **Scoop** sebagai metode utama untuk memasang dependency command-line. Scoop dapat menginstal aplikasi melalui command line sekaligus menangani dependency yang diperlukan.


> ⭐ **Scoop direkomendasikan** karena proses instalasinya dapat dilakukan dari PowerShell biasa tanpa harus membuka PowerShell sebagai Administrator.


### 1. Periksa PowerShell

Scoop membutuhkan PowerShell 5.1 atau yang lebih baru.

Periksa versi PowerShell:

```powershell
$PSVersionTable.PSVersion
```

---

### 2. Izinkan eksekusi script untuk user saat ini

Buka **PowerShell biasa**, kemudian jalankan:

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser

irm get.scoop.sh | iex
```

Penggunaan `RemoteSigned` merupakan konfigurasi yang direkomendasikan oleh dokumentasi Scoop untuk mengizinkan script yang diperlukan tanpa menggunakan `Unrestricted`.

---

### 3. Install Scoop

Jalankan:

```powershell
Invoke-RestMethod -Uri https://get.scoop.sh | Invoke-Expression
```

---

### 4. Install dependency

Install dependency dasar:

```powershell
scoop install git gcc mingw make unzip ripgrep rustup curl tar
scoop install neovim
```

Kemudian aktifkan Rust stable toolchain:

```powershell
rustup default stable
```

---

# 🐍 Instalasi Python

Nvim-Komea membutuhkan Python 3 sebagai runtime utama untuk workflow Python.

## Windows

* Buka situs resmi [Python](www.python.org)
* Buka tab Downloads.
* Pilih Python yang tertera pada bagian Download for Windows. Umumnya, Python yang ditampilkan adalah versi terbaru.
* Klik tombolnya untuk memulai proses download secara otomatis
* Jalankan file installer. Di halaman awal installer,  ada beberapa hal yang HARUS diperhatikan, seperti:
  * Centang box **‘Install launcher for all users’**
  * Centang box **‘Add Python 3.xx to PATH’**
  * Klik pilihan install **Install Now**
  * Setelah proses install, kamu bakal melihat opsi **Disable path length limit**. Klik opsi tersebut
* Verifikasi python sudah terinstall dengan benar :
  * Buka Command Prompt atau PowerShell
  * Ketikkan perintah **python --version** lalu enter
  * Proses instalasi berhasil apabila muncul info versi python

> **Penting:** Python diperlukan sebelum mencoba memasang `Pylsp` melalui Mason karena Mason membuat environment Python untuk package tersebut.

---

# 🔤 Nerd Font

**Nerd Font** dibutuhkan untuk menampilkan beberapa komponen UI yang memanfaatkan ikon. Tanpa Nerd Font, beberapa ikon akan ditampilkan sebagai karakter yang tidak sesuai.

Beberapa pilihan Nerd Font yang dapat digunakan:

- [JetBrainsMono Nerd Font](https://github.com/ryanoasis/nerd-fonts/releases/download/v3.5.0/JetBrainsMono.zip)
- [CaskaydiaCove Nerd Font](https://github.com/ryanoasis/nerd-fonts/releases/download/v3.5.0/CascadiaCode.zip)
- [FiraCode Nerd Font](https://github.com/ryanoasis/nerd-fonts/releases/download/v3.5.0/FiraCode.zip)
- [Hack Nerd Font](https://github.com/ryanoasis/nerd-fonts/releases/download/v3.5.0/Hack.zip)
- [FantasqueSansM Nerd Font](https://github.com/ryanoasis/nerd-fonts/releases/download/v3.5.0/FantasqueSansMono.zip)

Setelah Nerd Font terinstal, pilih font tersebut sebagai font pada terminal yang digunakan untuk menjalankan Neovim.

---

# 🚀 Instalasi Nvim-Komea

## 🐧 Linux

### 1. Backup konfigurasi lama

Jika Anda sudah memiliki konfigurasi Neovim, sangat disarankan untuk membuat backup terlebih dahulu. Jika tidak punya, lewati langkah ini dan langsung saja lakukan clone repository

Jalankan:

```bash
if [ -d "$HOME/.config/nvim" ]; then
    mv "$HOME/.config/nvim" "$HOME/.config/nvim.bak"
fi
```

### 2. Clone repository

Jalankan:

```bash
git clone https://github.com/KomeaMiehet/Nvim-Komea.git ~/.config/nvim
```

### 3. Jalankan Neovim

```bash
nvim
```

Pada proses pertama, plugin manager akan mengunduh dan memasang plugin yang dibutuhkan oleh konfigurasi. Tunggu hingga proses instalasi selesai.

---

## 🪟 Windows

### 1. Backup konfigurasi lama

Jika Anda sudah memiliki konfigurasi Neovim, sangat disarankan untuk membuat backup terlebih dahulu. Jika tidak punya, lewati langkah ini dan langsung saja lakukan clone repository.
Buka PowerShell dan jalankan:

```powershell
$nvimPath = "$env:LOCALAPPDATA\nvim"
$backupPath = "$env:LOCALAPPDATA\nvim.bak"

if (Test-Path $nvimPath) {
    Rename-Item $nvimPath $backupPath
}
```

Perintah tersebut akan mengubah nama konfigurasi lama dari **nvim** menjadi **nvim.bak**, sehingga konfigurasi lama tetap dapat dikembalikan jika diperlukan.

---

### 2. Clone repository

Jalankan:

```powershell
git clone https://github.com/KomeaMiehet/Nvim-Komea.git "$env:LOCALAPPDATA\nvim"
```

### 3. Jalankan Neovim

```powershell
nvim
```

Pada proses pertama, plugin manager akan mengunduh dan memasang plugin yang diperlukan. Tunggu hingga proses instalasi selesai sebelum mulai menggunakan konfigurasi.

---

# 📦 Instalasi Pylsp & Ruff melalui Mason

Setelah Nvim-Komea berhasil dijalankan, **Pylsp dan Ruff perlu diinstal secara manual melalui Mason**. Hal ini merupakan bagian penting dari proses instalasi Nvim-Komea.


> ⚠️ **Penting:** pada konfigurasi Nvim-Komea, `Pylsp` dan `Ruff` **jangan diasumsikan akan terinstal otomatis**. Untuk memastikan environment sesuai dengan konfigurasi, instal kedua package tersebut secara manual.

---

## 1. Buka Mason

Jalankan Neovim:

```bash
nvim
```

Kemudian jalankan command:

```vim
:Mason
```

Mason akan membuka interface pengelolaan package.

---

## 2. Install Pylsp dan Ruff

Di dalam interface Mason, tekan tombol **/** lalu cari:

```text
python-lsp-server
```

Kemudian pilih package tersebut dan lakukan instalasi dengan menekan tombol **i**

Package:

```text
python-lsp-server
```

Setelah instalasi selesai, tekan tombol **/** lalu cari:

```text
ruff
```
Kemudian pilih package tersebut dan lakukan instalasi dengan menekan tombol **i**

Setelah instalasi selesai, Anda dapat memeriksa statusnya melalui Mason. Anda juga dapat memeriksa executable dari dalam Neovim:

```vim
:checkhealth mason
```

---

# 🐞 Instalasi Debugpy

`debugpy` digunakan sebagai debugger Python untuk integrasi `nvim-dap-python`.

Metode instalasi berbeda tergantung sistem operasi.

## CachyOS / Arch Linux

Gunakan repository sistem:

```bash
sudo pacman -S python-debugpy
```

---

## Windows

Install melalui Python:

```powershell
python -m pip install debugpy
```

---

## Ubuntu / Debian

Jika `debugpy` belum tersedia melalui package manager sistem, Anda dapat memasangnya menggunakan Python:

```bash
python3 -m pip install debugpy
```

> **Catatan:** metode instalasi `debugpy` di atas merupakan alternatif untuk sistem yang tidak menyediakan package `debugpy` yang sesuai. Pada CachyOS/Arch Linux, Nvim-Komea menggunakan package `python-debugpy` dari repository sistem.

---

# 🧪 Pengujian Sederhana

Buat file:

```text
main.py
```

dengan isi:

```python
def sapa(nama):
    return f"Halo, {nama}"


pesan = sapa("Nvim-Komea")
print(pesan)
```

Kemudian jalankan file tersebut menggunakan fitur Code Runner yang disediakan oleh konfigurasi.

Untuk menguji formatter dan linter, buat kesalahan sederhana atau kode yang tidak mengikuti aturan Ruff, kemudian simpan file. Jika konfigurasi berjalan dengan benar, diagnostics dan formatting akan diproses sesuai konfigurasi Nvim-Komea.

---

# ⌨️ Keybindings

Nvim-Komea menyediakan berbagai shortcut untuk mempercepat workflow sehari-hari.

Karena tidak semua shortcut menggunakan `spasi` sebagai awalan, konfigurasi ini menyediakan **dua jenis cheatsheet**.

## 📖 Which-Key

untuk membuka menu shortcut yang menggunakan `spasi` sebagai *leader key*, tekan:

```text
spasi
```

Which-Key akan menampilkan shortcut yang tersedia secara interaktif sehingga pengguna tidak perlu menghafalkan seluruh kombinasi tombol.

---

## 📋 Cheatsheet Tanpa Plugin

Selain Which-Key, Nvim-Komea menyediakan cheatsheet khusus untuk shortcut yang **tidak menggunakan `Space` sebagai awalan**.
Tekan:

```text
Space + C
```

untuk membuka floating window cheatsheet. Contoh shortcut yang dapat ditampilkan:

```text
Ctrl + S
Ctrl + 1
Ctrl + 2
Ctrl + ...
```

Floating window tersebut juga menyediakan **fitur pencarian**. Dengan demikian, pengguna dapat langsung mengetik kata atau kombinasi tombol yang ingin dicari tanpa harus melakukan scrolling secara manual.

> 💡 Fitur ini dibuat karena shortcut seperti `Ctrl + S`, `Ctrl + 1`, dan shortcut sejenisnya tidak dapat ditampilkan melalui struktur menu Which-Key yang menggunakan `spasi` sebagai awalan.

---

# 🖼️ Pratinjau Tampilan

Berikut beberapa preview dari tampilan dan fitur Nvim-Komea.

## 📷 Dashboard

<details>
  <summary><b>Klik di sini untuk melihat Pratinjau Dashboard</b></summary>
  <br>

  <a href="gambar/dashboard.jpg" target="_blank">
    <img
      src="gambar/dashboard.jpg"
      alt="Dashboard Nvim-Komea"
      width="100%"
    >
  </a>
</details>

---

## 📷 Mode dan Tema Lualine

<details>
  <summary><b>Klik di sini untuk melihat Pratinjau Mode dan Tema Lualine</b></summary>
  <br>

  <a href="gambar/lualine.webp" target="_blank">
    <img
      src="gambar/lualine.webp"
      alt="Mode dan Tema Lualine Nvim-Komea"
      width="100%"
    >
  </a>
</details>

---

## 📷 Fix dan Format on Save

<details>
  <summary><b>Klik di sini untuk melihat Pratinjau Fix dan Format on Save</b></summary>
  <br>

  <a href="gambar/format.webp" target="_blank">
    <img
      src="gambar/format.webp"
      alt="Fix dan Format on Save"
      width="100%"
    >
  </a>
</details>

---

# 🔌 Daftar Plugin Core

Nvim-Komea menggunakan sejumlah plugin untuk membangun workflow Python yang terintegrasi. Berikut adalah plugin yang digunakan oleh konfigurasi ini:

### LSP & Package Management

- `neovim/nvim-lspconfig`
- `williamboman/mason.nvim`
- `williamboman/mason-lspconfig.nvim`

### Autocomplete & Editing

- `saghen/blink.cmp`
- `windwp/nvim-autopairs`
- `numToStr/Comment.nvim`
- `JoosepAlviste/nvim-ts-context-commentstring`

### UI & Interface

- `folke/noice.nvim`
- `MunifTanjim/nui.nvim`
- `nvim-tree/nvim-web-devicons`
- `nvim-lualine/lualine.nvim`
- `olimorris/onedarkpro.nvim`
- `folke/snacks.nvim`
- `folke/which-key.nvim`

### Syntax & Treesitter

- `nvim-treesitter/nvim-treesitter`
- `hiphish/rainbow-delimiters.nvim`

### Utility

- `nvim-lua/plenary.nvim`

### Code Runner

- `CRAG666/code_runner.nvim`

### Debugging

- `mfussenegger/nvim-dap`
- `theHamsta/nvim-dap-virtual-text`
- `rcarriga/nvim-dap-ui`
- `nvim-neotest/nvim-nio`
- `mfussenegger/nvim-dap-python`


---

# 🔄 Update Nvim-Komea

Karena konfigurasi ini disimpan dalam Git repository, pembaruan dapat dilakukan dengan:

```bash
git pull
```

Jalankan command tersebut dari direktori konfigurasi Nvim-Komea.

Linux:

```bash
cd ~/.config/nvim
git pull
```

Windows:

```powershell
Set-Location "$env:LOCALAPPDATA\nvim"
git pull
```

Setelah melakukan update, jalankan Neovim kembali dan pastikan plugin telah diperbarui sesuai konfigurasi terbaru.

---

# 🤝 Atribusi & Apresiasi

## 🤲 Puji dan Syukur

Segala puji bagi Allah SWT, Tuhan Semesta Alam, atas limpahan rahmat dan kemudahan-Nya sehingga perancangan lingkungan kerja digital yang produktif ini dapat diselesaikan dengan baik.

Segala bentuk pencapaian, kemudahan, dan kelancaran dalam proses pengembangan konfigurasi ini tidak terlepas dari pertolongan dan kehendak-Nya.

---

## 💡 Inspirasi Proyek

Apresiasi dan terima kasih saya sampaikan kepada **[pojokcodeid](https://github.com)**.

Repositori dan konsep konfigurasi yang dibagikan telah memberikan fondasi inspirasi yang berharga bagi saya dalam menyusun Nvim-Komea. Konsep tersebut kemudian saya kembangkan dan sesuaikan kembali berdasarkan preferensi, kebutuhan, dan workflow pribadi saya.

---

# 📜 Lisensi

Copyright (c) 2026 Komea Miehet

Nvim-Komea dirilis menggunakan **MIT License**.

MIT License memberikan izin untuk menggunakan, menyalin, memodifikasi, menggabungkan, menerbitkan, mendistribusikan, memberikan sublisensi, dan/atau menjual salinan perangkat lunak, dengan ketentuan bahwa pemberitahuan hak cipta dan pemberitahuan lisensi tetap disertakan pada seluruh salinan atau bagian substansial dari perangkat lunak.

Perangkat lunak disediakan **"AS IS"**, tanpa jaminan apa pun, baik tersurat maupun tersirat. Penulis atau pemegang hak cipta tidak bertanggung jawab atas klaim, kerusakan, atau kewajiban lain yang timbul akibat penggunaan perangkat lunak.

Untuk ketentuan lisensi selengkapnya, lihat file:

```text
LICENSE
```

pada repository Nvim-Komea.

---

# ⭐ Penutup

Terima kasih telah menggunakan atau mencoba Nvim-Komea. ❤️

Jika konfigurasi ini bermanfaat bagi Anda, jangan ragu untuk memberikan ⭐ pada repository dan membagikannya kepada pengguna Neovim lainnya.
