local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Waduhhh gagal ngeclone lazy.nvim:\n", "ErrorMsg" },
			{ out, "WarningMsg" },
			{ "\nTekan tombol apa aja kalo mo keluar..." },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end
vim.opt.rtp:prepend(vim.env.LAZY or lazypath)

local function get_lazy_ui_icons()
	local status_ok, user_icons = pcall(require, "user.icons")
	local icons = status_ok and user_icons.ui or {}
	return {
		ft = icons.ft,
		lazy = icons.Bell and (icons.Bell .. " ") or "💤 ",
		loaded = icons.CheckCircle or "●",
		not_loaded = icons.not_loaded or "○",
	}
end

require("lazy").setup({
	spec = {
		{ import = "plugins" },
	},
	lockfile = vim.fn.stdpath("config") .. "/lazy-lock.json",
	concurrency = 2,
	timeout = 300,
	ui = {
		backdrop = 100,
		border = "rounded",
		browser = "chrome",
		throttle = 40,
		custom_keys = {
			["<localleader>l"] = false,
		},
		icons = get_lazy_ui_icons(),
	},
	change_detection = { enabled = false, notify = false },
	checker = { enabled = false },
	performance = {
		cache = { enabled = true },
		rtp = {
			disabled_plugins = {
				"gzip", "matchit", "matchparen", "netrwPlugin", "tarPlugin", "tohtml", "tutor", "zipPlugin"
			},
		},
	},
})
