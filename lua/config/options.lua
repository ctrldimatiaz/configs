local opt = vim.opt

--------------------------------------------------
-- Leader
--------------------------------------------------

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

--------------------------------------------------
-- UI
--------------------------------------------------

opt.number = true
opt.relativenumber = true

opt.cursorline = true
opt.signcolumn = "yes"

opt.termguicolors = true

opt.wrap = false

opt.scrolloff = 8
opt.sidescrolloff = 8

opt.numberwidth = 4

opt.laststatus = 3

opt.showmode = false

--------------------------------------------------
-- Tabs
--------------------------------------------------

opt.expandtab = true
opt.shiftwidth = 4
opt.tabstop = 4
opt.softtabstop = 4

opt.smartindent = true

--------------------------------------------------
-- Search
--------------------------------------------------

opt.ignorecase = true
opt.smartcase = true

opt.incsearch = true
opt.hlsearch = true

--------------------------------------------------
-- Mouse
--------------------------------------------------

opt.mouse = "a"

--------------------------------------------------
-- Clipboard
--------------------------------------------------

opt.clipboard = "unnamedplus"

--------------------------------------------------
-- Undo
--------------------------------------------------

opt.undofile = true

--------------------------------------------------
-- Splits
--------------------------------------------------

opt.splitbelow = true
opt.splitright = true

--------------------------------------------------
-- Completion
--------------------------------------------------

opt.completeopt = {
    "menu",
    "menuone",
    "noselect",
    "popup",
}

--------------------------------------------------
-- Performance
--------------------------------------------------

opt.updatetime = 200

opt.timeoutlen = 300

--------------------------------------------------
-- Misc
--------------------------------------------------

opt.confirm = true

opt.swapfile = false

--------------------------------------------------
-- Mason binaries
--------------------------------------------------

vim.env.PATH = vim.fn.stdpath("data")
    .. "/mason/bin:"
    .. vim.env.PATH
