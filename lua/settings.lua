-- [[ Setting options ]]

-- Use <space> as leader
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- sync with OS clipboard
vim.schedule(function() vim.o.clipboard = 'unnamedplus' end)

-- [[ Editing ]]
-- indentation (2 spaces, JS)
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.expandtab = true
vim.opt.breakindent = true

-- [[ Look and feel ]]
-- fonts
vim.opt.termguicolors = true

-- floats
vim.o.winborder = 'rounded'

vim.opt.showmode = false

-- cursor
vim.o.cursorline = true
vim.o.cursorlineopt = 'number'
-- left gutter
vim.opt.number = true
vim.opt.relativenumber = true
vim.wo.signcolumn = 'number'

-- folds
vim.wo.foldcolumn = '1'
vim.wo.foldmethod = 'manual'
vim.wo.foldtext = ''

-- save these view options
vim.opt.viewoptions = { 'folds' }

vim.opt.fillchars = {
    eob = ' ',
    fold = '·',
    foldclose = '-',
    foldopen = '+',
    foldsep = ' ',
    foldinner = ' ',
    msgsep = '─',
}

-- scrolling
vim.o.scrolloff = 2

vim.opt.linebreak = true
vim.opt.list = true -- list (show) invisible characters
vim.opt.listchars = { tab = '› ', trail = '·' }

-- how/when we split
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.inccommand = 'split'

vim.opt.undofile = true
vim.opt.confirm = true
vim.opt.mouse = 'nvc'

vim.opt.updatetime = 250
vim.opt.timeoutlen = 500

-- searching
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- completion (took from maria solos)
vim.o.completeopt = 'menuone,noselect,noinsert'
vim.o.pumheight = 15

-- use project local configs
vim.o.exrc = true
vim.o.secure = true
