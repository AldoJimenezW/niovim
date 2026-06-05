-- ~/.config/nvim/lua/config/options.lua
-- Core editor behavior. These are vim/neovim settings, no plugins involved.

local opt = vim.opt

-- Line numbers
opt.number = true          -- show absolute number on the current line
opt.relativenumber = true  -- show relative numbers on the others (easy j/k jumps)

-- Indentation: 2 spaces (web standard). Treesitter/LSP refine this per language.
opt.tabstop = 2            -- a <Tab> looks like 2 columns
opt.shiftwidth = 2         -- indentation width for >> and autoindent
opt.expandtab = true       -- insert spaces instead of a real tab character
opt.smartindent = true     -- basic automatic indentation

-- Search
opt.ignorecase = true      -- case-insensitive by default...
opt.smartcase = true       -- ...unless the query has an uppercase letter
opt.incsearch = true       -- jump to matches while typing
opt.hlsearch = false       -- don't keep matches highlighted after searching

-- UI
opt.termguicolors = true   -- enable 24-bit color (required by modern colorschemes)
opt.signcolumn = "yes"     -- always show the sign column so text doesn't shift
opt.cursorline = true      -- highlight the line the cursor is on
opt.scrolloff = 8          -- keep 8 lines of context above/below the cursor
opt.wrap = false           -- don't wrap long lines
opt.splitright = true      -- vertical splits open to the right
opt.splitbelow = true      -- horizontal splits open below

-- Behavior
opt.mouse = "a"               -- enable the mouse in all modes
opt.clipboard = "unnamedplus" -- use the system clipboard for yank/paste
opt.undofile = true           -- persistent undo history across sessions
opt.swapfile = false          -- no swap files
opt.updatetime = 250          -- faster CursorHold events (used by some plugins)
opt.timeoutlen = 400          -- time (ms) to wait for a mapped sequence
