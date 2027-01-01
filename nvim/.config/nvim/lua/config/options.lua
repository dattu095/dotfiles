local opt = vim.opt

-- Appearance
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.termguicolors = true
opt.showmode = false
opt.laststatus = 3
opt.fillchars = { eob = " " }

-- Scrolling and layout
opt.wrap = false
opt.scrolloff = 8
opt.sidescrolloff = 4
opt.splitkeep = "screen"
opt.splitbelow = true
opt.splitright = true
opt.equalalways = true
opt.eadirection = "both"

-- Indentation
opt.tabstop = 2
opt.shiftwidth = 2
opt.softtabstop = 2
opt.expandtab = true
opt.smartindent = true

-- Search 
opt.ignorecase = true
opt.smartcase = true
opt.incsearch = true
opt.hlsearch = true

-- Matching and completion
opt.showmatch = false
opt.pumheight = 10
opt.pumblend = 10
opt.completeopt = { "menu", "menuone", "noselect" }

-- Conceal and syntax
opt.conceallevel = 2
opt.concealcursor = ""
opt.synmaxcol = 300

-- Editing and persistence
opt.backspace = { "indent", "eol", "start" }
opt.backup = false
opt.writebackup = false
opt.swapfile = false
opt.undofile = true

-- Keep undo history in Neovim's state directory
local undodir = vim.fn.stdpath("state") .. "/undo"
vim.fn.mkdir(undodir, "p")
opt.undodir = undodir

-- Avoid continuing comments on the next line.
opt.formatoptions:remove({ "c", "r", "o" })

-- Performance and responsiveness
opt.updatetime = 300
opt.timeoutlen = 500
opt.ttimeoutlen = 50

-- Navigation
opt.path:append("**")
opt.mouse = ""
opt.iskeyword:append("-")
opt.wildmenu = true
opt.wildmode = "longest:full,full" 

-- Clipboard
opt.clipboard:append("unnamedplus")

-- Diff
opt.diffopt:append("linematch:60")
opt.foldenable = false

-- Don't show the intro screen
opt.shortmess:append("I")
