vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.g.rust_recommended_style = 0
vim.opt.number = true
--you can set it to false this option if you don't like relative numbers
vim.opt.relativenumber = true
--vim.opt.guicursor = ""
vim.opt.wrap = false
vim.opt.backup = false
vim.opt.swapfile = false
vim.opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
vim.opt.cursorline = true

vim.opt.undofile = true
vim.opt.hlsearch = false
vim.opt.incsearch = true
vim.opt.scrolloff = 8

vim.opt.updatetime = 50

vim.g.autoformat = true
vim.g.mapleader = " "
