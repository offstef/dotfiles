vim.opt.termguicolors = true
vim.opt.autowriteall = true
vim.opt.relativenumber = true
vim.opt.number = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"
vim.g.mapleader = " "

-- From vanderoost/dotfiles
vim.o.textwidth = 88
vim.o.breakindent = true
vim.o.mousescroll = "ver:1,hor:1"
vim.o.smoothscroll = true
vim.o.splitright = true
vim.o.splitbelow = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.undofile = true
vim.o.clipboard = "unnamedplus"
vim.o.winborder = "rounded"
vim.o.list = true
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

vim.api.nvim_create_autocmd("FileType", {
    callback = function() vim.opt_local.formatoptions:remove("o") end,
})
vim.api.nvim_create_autocmd("TextYankPost", {
    callback = function() vim.hl.on_yank() end,
})
