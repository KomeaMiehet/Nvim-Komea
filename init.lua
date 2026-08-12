vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

local disabled_builtins = {
  "netrw", "netrwPlugin", "netrwSettings", "netrwFileHandlers",
  "remote_plugins", "gzip", "zip", "zipPlugin", "tar", "tarPlugin",
  "matchit", "matchparen", "tohtml", "tutor", "getscript",
  "getscriptPlugin", "vimball", "vimballPlugin", "logipat", "rrhelper",
}
for i = 1, #disabled_builtins do
  vim.g["loaded_" .. disabled_builtins[i]] = 1
end

local function load_user_configs()
  local modules = { "user.options", "user.keymaps", "user.autocmd", "user.lazy_config" }
  for i = 1, #modules do
    pcall(require, modules[i])
  end
end
load_user_configs()

-- NOTIFIER / BANNER IKLAN PRIVATE
local custom_notif_style = function(buf, notif, ctx)
  local render = ctx.notifier:get_render("compact")
  render(buf, notif, ctx)
  vim.schedule(function()
    notif.layout.top = notif.layout.top + 1
    ctx.notifier:process()
  end)
end

vim.api.nvim_create_autocmd("User", {
  pattern = "VeryLazy",
  callback = function()
    Snacks.notifier("menerima kursus private :\n\nDasar-dasar Bahasa Pemrograman Python\n\nTelegram : @KomeaMiehet", "info", {
      title = "KOMEA'S COURSE",
      timeout = 7000,
      icon = " ",
      style = custom_notif_style,
    })

    pcall(require, "user.gado")
    pcall(require, "user.contekan")
  end,
})
