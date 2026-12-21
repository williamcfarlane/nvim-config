-- Line numbers
vim.opt.number = true             -- show the line number of the current line
vim.opt.relativenumber = true     -- other lines show their distance from the cursor (handy for 5j, 3k)
vim.opt.cursorline = true         -- highlight the line the cursor is on

-- Tabs & indentation
vim.opt.shiftwidth = 4            -- >>, << and auto-indent move by 4 columns
vim.opt.tabstop = 4               -- a Tab character displays as 4 columns wide
vim.opt.softtabstop = 4           -- Tab/Backspace in insert mode move by 4 columns
vim.opt.expandtab = true          -- pressing Tab inserts spaces instead of a Tab character
vim.opt.smartindent = true        -- indent new lines automatically based on the code (e.g. after {)

-- Search
vim.opt.ignorecase = true         -- searches ignore upper/lower case...
vim.opt.smartcase = true          -- ...unless the search contains a capital letter
vim.opt.hlsearch = false          -- don't leave matches highlighted after a search
vim.opt.incsearch = true          -- show matches while you're still typing the search

-- Look & feel
vim.opt.termguicolors = true      -- use full 24-bit colour so themes display correctly
vim.opt.signcolumn = "yes"        -- always show the left margin (errors, git marks) so text doesn't jump
vim.opt.scrolloff = 8             -- keep 8 lines visible above/below the cursor when scrolling
vim.opt.wrap = false              -- long lines run off the screen instead of wrapping

-- Behaviour
vim.opt.clipboard = "unnamedplus" -- yank (y) and paste (p) use the Mac system clipboard
vim.opt.mouse = "a"               -- mouse works in all modes (click, scroll, select)
vim.opt.undofile = true           -- keep undo history after closing and reopening a file
vim.opt.swapfile = false          -- don't create .swp backup files
vim.opt.updatetime = 250          -- ms of idle before Neovim fires events (faster LSP hovers, git signs)
vim.opt.splitright = true         -- :vsplit opens the new window on the right
vim.opt.splitbelow = true         -- :split opens the new window below
