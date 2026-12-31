vim.g.mapleader = " "

vim.opt.expandtab = false
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.undofile = true

vim.opt.nu = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.cursorlineopt = "number"
vim.opt.signcolumn = "yes:1"
vim.opt.wrap = false
vim.opt.scrolloff = 8
vim.opt.isfname:append("@-@")

vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = false
vim.opt.updatetime = 300

vim.opt.winborder = "rounded"
vim.opt.laststatus = 3
vim.opt.showtabline = 0
vim.opt.showmode = false
vim.opt.cmdheight = 0
vim.opt.termguicolors = true

require("vim._core.ui2").enable()
