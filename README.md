# Nvim-Komea

**Nvim-Komea** adalah konfigurasi [Neovim](https://neovim.io/) yang dirancang secara khusus untuk **pemrograman Python** dengan fokus utama pada **performa, efisiensi, dan kecepatan startup**.

Konfigurasi ini dibuat dengan mempertimbangkan penggunaan pada perangkat dengan spesifikasi rendah (*low-end*) tapi proses startup Neovim tetap ringan dan cepat. Meskipun mengutamakan performa, Nvim-Komea tetap menyediakan berbagai fitur yang dibutuhkan untuk membangun workflow Python yang dibutuhkan.

Repositori ini juga berfungsi sebagai **dokumentasi sekaligus backup konfigurasi pribadi**, sehingga lingkungan kerja Neovim dapat dipulihkan dengan cepat pada perangkat lain menggunakan Git.

> 🐍 **Nvim-Komea difokuskan untuk Python.**
>
> Beberapa konfigurasi dan dependency untuk bahasa pemrograman lain sengaja tidak diaktifkan untuk menjaga penggunaan resource dan mempercepat *startup time*.


## ⚡ Fitur Utama
- **Ringan:** Konfigurasi dibuat seoptimal mungkin untuk menghindari *bottleneck* yang dapat menyebabkan Neovim membutuhkan waktu lama ketika pertama kali dijalankan.
- **Python-Focused:**
- menyediakan integrasi **Code Runner** sehingga program Python dapat dijalankan langsung dari dalam Neovim. Output program dapat ditampilkan menggunakan beberapa mode tampilan, seperti **Floating Window** dan **Tab**. Pengguna dapat mengganti mode tersebut sesuai kebutuhan tanpa perlu mengubah konfigurasi secara manual.
- menyediakan menu untuk mengganti **mode dan tema Lualine** secara langsung dari dalam Neovim. Dengan fitur ini, pengguna dapat menyesuaikan tampilan statusline tanpa harus mengedit file konfigurasi secara manual.
- menyediakan fitur untuk membantu membuat tanda kurung secara otomatis ketika memilih autocomplete tertentu.
Sebagai contoh, ketika mengetik **str** kemudian memilih autocomplete, terbentuk tanda kurung dan kursor berada di tengah tanda kurung secara otomatis dan hasilnya dapat menjadi **str(|)**. Hal yang sama dapat membantu ketika menggunakan berbagai class/function lainnya.
- menyediakan 2 mode cheatsheet, yaitu mode plugin whichkey (diawali dengan tombol spasi) dan mode tanpa plugin (tanpa diawali spasi).
- serta fitur-fitur lainnya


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


# 🤝 Atribusi & Apresiasi

## 🤲 Puji dan Syukur

Segala puji bagi Alloh SWT, Tuhan Semesta Alam, atas limpahan rahmat dan kemudahan-Nya sehingga perancangan lingkungan kerja digital yang produktif ini dapat diselesaikan dengan baik.

Segala bentuk pencapaian, kemudahan, dan kelancaran dalam proses pengembangan konfigurasi ini tidak terlepas dari pertolongan-Nya.


## 💡 Inspirasi Proyek

Apresiasi dan terima kasih saya sampaikan kepada **[pojokcodeid](https://github.com)**.

Konsep konfigurasi neovim yang dibagikan di reponya telah memberikan fondasi inspirasi yang berharga bagi saya dalam menyusun Nvim-Komea. Konsep tersebut kemudian saya kembangkan dan sesuaikan kembali berdasarkan preferensi, kebutuhan, dan workflow pribadi saya.

