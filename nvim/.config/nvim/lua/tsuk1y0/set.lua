-- Leaders
vim.g.mapleader = " "
vim.keymap.set({ "n", "v" }, "<Space>", "<Nop>", { silent = true })
vim.g.maplocalleader = "\\"

-- Interface and line numbers
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.colorcolumn = "80"
vim.opt.termguicolors = true
vim.opt.scrolloff = 999

-- Indentation and tabs
vim.opt.expandtab = false
vim.opt.tabstop = 4
vim.opt.softtabstop = 0
vim.opt.shiftwidth = 0
vim.opt.smartindent = true

-- Hidden characters display
vim.opt.list = true
vim.opt.listchars = { tab = '│ ', trail = '•' }

-- Text behavior
vim.opt.wrap = true

-- Smart search case
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- System settings
-- vim.opt.clipboard = "unnamedplus"
vim.opt.timeoutlen = 500
vim.opt.undofile = true
vim.opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.writebackup = false

