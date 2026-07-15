-- General vim options configuration
-- See :help vim.opt for more information
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
local opt = vim.opt
local g = vim.g

-- Set leader keys
g.mapleader = " "
g.maplocalleader = " "

-- Font configuration
g.have_nerd_font = true

-- Indentation settings - Default: 4 spaces for all files
opt.expandtab = true -- Convert tabs to spaces
opt.shiftwidth = 4 -- Number of spaces for each indentation level
opt.softtabstop = 4 -- Number of spaces for tab key
opt.tabstop = 4 -- Number of spaces that a tab counts for
opt.smartindent = true -- Smart autoindenting
opt.autoindent = true -- Copy indent from current line

-- Additional indentation settings
opt.smarttab = true -- Smart handling of tab key
opt.shiftround = true -- Round indent to multiple of shiftwidth

-- Line numbers
opt.number = true
opt.relativenumber = true

-- Visual settings
opt.fillchars:append({ eob = " " })
opt.cursorline = false
opt.scrolloff = 15
opt.signcolumn = "yes"
opt.showmode = false

-- Text wrapping
opt.wrap = true
opt.whichwrap:append({ ["<"] = true, [">"] = true, ["h"] = true, ["l"] = true })
opt.breakindent = true

-- Search settings
opt.ignorecase = true
opt.smartcase = true
opt.inccommand = "split"

-- File handling
opt.undofile = true
opt.updatetime = 250

-- Splits configuration
opt.splitright = true
opt.splitbelow = true

-- Input settings
opt.mouse = ""
opt.timeoutlen = 300

-- Clipboard
vim.schedule(function()
	opt.clipboard = "unnamedplus"
end)

-- Whitespace (commented out as per original config)
-- opt.list = true
-- opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
