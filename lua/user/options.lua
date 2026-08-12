vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_node_provider = 0

vim.g.python3_host_prog = "/usr/bin/python3"

local options = {
	backspace = "indent,eol,start,nostop",
	clipboard = "unnamedplus",
	cmdheight = 0,
	completeopt = { "menu", "menuone", "noselect" },
	copyindent = true,
	cursorline = true,
	expandtab = true,
	fileencoding = "utf-8",
	fillchars = { eob = " " },
	history = 50,
	ignorecase = true,
	laststatus = 3,
	guicursor = "n-v-c:block,i-ci-ve:ver25,r-cr:hor20,o:hor50,a:blinkwait700-blinkoff400-blinkon250-Cursor/lCursor,sm:block-blinkwait175-blinkoff150-blinkon175",
	mouse = "a",
	number = true,
	preserveindent = true,
	pumheight = 10,
	relativenumber = true,
	scrolloff = 8,
	shiftwidth = 2,
	showmode = false,
	showtabline = 2,
	sidescrolloff = 8,
	signcolumn = "yes",
	smartcase = true,
	splitbelow = true,
	splitright = true,
	swapfile = false,
	tabstop = 2,
	timeoutlen = 300,
	undofile = true,
	updatetime = 300,
	wrap = false,
	writebackup = false,
	guifont = "Hasklug Nerd Font:h15",
	whichwrap = "bs<>[]hl",
}

local vim_opt = vim.opt
for k, v in pairs(options) do
	vim_opt[k] = v
end
