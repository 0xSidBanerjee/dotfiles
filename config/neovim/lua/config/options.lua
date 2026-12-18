local opt = vim.opt

vim.g.mapleader = " "
vim.g.maplocalleader = " "

opt.number = true
opt.relativenumber = true
opt.signcolumn = "yes"
opt.wrap = false
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.smartindent = true
opt.ignorecase = true
opt.smartcase = true
opt.termguicolors = true
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.updatetime = 250
opt.splitbelow = true
opt.splitright = true
opt.completeopt = "menu,menuone,noselect"
opt.clipboard = "unnamedplus"

-- Go: gofmt uses tabs
vim.api.nvim_create_autocmd("FileType", {
  pattern = "go",
  callback = function()
    opt.tabstop = 4
    opt.shiftwidth = 4
    opt.expandtab = false
  end,
})
