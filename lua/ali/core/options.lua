vim.cmd("let g:netrw_liststyle = 3")
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_python3_provider = 0
vim.g.loaded_ruby_provider = 0

local opt = vim.opt

opt.relativenumber = true
opt.number = true

--tabs & indentation
opt.tabstop = 2 --spaces tabs(prettier defualt)
opt.shiftwidth = 2 --space for indent width
opt.expandtab = true --expand tab to spaces
opt.autoindent = true --copy and paste from current line when starting new one

opt.wrap = false

opt.ignorecase = true
opt.smartcase = true

opt.cursorline = true

opt.termguicolors = true
opt.background = "dark"
opt.signcolumn = "yes"

opt.backspace = "indent,eol,start"

opt.clipboard:append("unnamedplus")

opt.splitright = true
opt.splitbelow = true
opt.sessionoptions:append("localoptions")
