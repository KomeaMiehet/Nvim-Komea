return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    preset = "modern",
    win = { border = "rounded" },
    icons = { mappings = false },
    spec = {
      { "<leader>p", group = "  Pencarian" },
      { "<leader>t", group = "  Toggle" },
      { "<leader>r", group = "  Python" },
      { "<leader>d", group = "  Debug" },
      { "<leader>b", group = "  Buffers" },
      { "<leader>s", group = "  Split Layar" },
    },
  },
  keys = {
    -- Shortcut Utama Tunggal
    { "<leader>e", "<cmd>lua Snacks.explorer()<CR>", desc = "Explorer" },
    { "<leader>h", "<cmd>nohlsearch<CR>", desc = "Ilangin Highlight" },

    -- Sub-menu Pencarian
    { "<leader>pb", "<cmd>lua Snacks.picker.smart()<CR>", desc = "Nyari File" },
    { "<leader>pp", "<cmd>lua Snacks.picker.projects()<CR>", desc = "Nyari File Proyek" },
    { "<leader>pt", "<cmd>lua Snacks.picker.grep()<CR>", desc = "Nyari Teks" },
    { "<leader>pa", "<cmd>lua Snacks.picker.autocmds()<CR>", desc = "Nyari Auto Command" },
    { "<leader>pc", "<cmd>lua Snacks.picker.commands()<CR>", desc = "Nyari Command" },
    { "<leader>ph", "<cmd>lua Snacks.picker.highlights()<CR>", desc = "Nyari Highlight" },
    { "<leader>pk", "<cmd>lua Snacks.picker.keymaps()<CR>", desc = "Nyari Shortcut" },
    { "<leader>pw", "<cmd>lua Snacks.picker.colorschemes()<CR>", desc = "Nyari Colorscheme" },
    { "<leader>pf", "<cmd>lua Snacks.picker.grep_word()<CR>", desc = "Nyari Fungsi" },
    { "<leader>pr", "<cmd>lua Snacks.picker.recent()<CR>", desc = "File yg Pernah Dibuka" },
    { "<leader>pn", "<cmd>lua Snacks.picker.notifications()<CR>", desc = "Riwayat Notifikasi" },

    -- Sub-menu Toggle
    { "<leader>tz", "<cmd>lua Snacks.zen()<CR>", desc = "Mode Zen" },
    { "<leader>tp", "<cmd>lua Snacks.zen.zoom()<CR>", desc = "Mode Zoom" },
    { "<leader>tt", "<cmd>lua Snacks.terminal()<CR>", desc = "Terminal" },

    -- Sub-menu Python
    -- { "<leader>rx", "<cmd>Jaq float<CR>", desc = "Run With Jaq" },

    -- Sub-menu Buffers
    { "<leader>bm", "<cmd>lua Snacks.picker.buffers()<cr>", desc = "Munculin semua buffer" },
    { "<leader>bc", "<cmd>bdelete<cr>", desc = "Tutup buffernya" },
    {
      "<leader>bl",
      function()
        local current_buffer = vim.fn.bufnr("%")
        if current_buffer > 1 then
          vim.cmd("silent! " .. "1, " .. (current_buffer - 1) .. "bd")
        end
      end,
      desc = "Tutup sebelah kirinya",
    },
    {
      "<leader>br",
      function()
        local current_buffer = vim.fn.bufnr("%")
        local last_buffer = vim.fn.bufnr("$")
        if current_buffer < last_buffer then
          vim.cmd("silent! " .. (current_buffer + 1) .. "," .. last_buffer .. "bd")
        end
      end,
      desc = "Tutup sebelah kanannya",
    },
    { "<leader>bs", "<cmd>%bdelete|e#|bdelete#<cr>", desc = "Sisain satu buffer" },
    { "<leader>ba", "<cmd>bufdo bdelete<cr>", desc = "Tutup semua buffer" },

    -- Sub-menu Split Layar
    { "<leader>sv", "<cmd>vsplit<cr>", desc = "Pisah layar vertikal" },
    { "<leader>sh", "<cmd>split<cr>", desc = "Pisah layar horizontal" },
    { "<leader>sc", "<cmd>close<cr>", desc = "Tutup layar" },
  },
}
