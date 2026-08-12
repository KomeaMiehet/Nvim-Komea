local api = vim.api

vim.schedule(function()
  api.nvim_set_hl(0, "Visual", { bg = "#ADD8E6", fg = "#000000" })
  api.nvim_set_hl(0, "VisualNOS", { bg = "#ADD8E6", fg = "#000000" })
  api.nvim_set_hl(0, "FloatBorder", { fg = "#FFFF00", bg = "NONE" })
  api.nvim_set_hl(0, "SnacksPickerTitle", { bg = "NONE", fg = "#55FFFF" })
end)
