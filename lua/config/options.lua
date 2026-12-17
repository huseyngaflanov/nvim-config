-- Options are automatically loaded before lazy.nvim startup.
require("config.remote_clipboard").setup()

local opt = vim.opt

-- Show each line's actual position in the file.
opt.number = true
opt.relativenumber = false
opt.signcolumn = "yes"
opt.cursorline = true

-- Three-space indentation. Filetype rules and .editorconfig can override this
-- where a language or repository requires a different style (e.g. Makefiles).
opt.expandtab = true
opt.tabstop = 3
opt.softtabstop = 3
opt.shiftwidth = 3
opt.shiftround = true
opt.autoindent = true
opt.smartindent = true

-- Keep context visible and split windows in predictable directions.
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.wrap = false
opt.splitbelow = true
opt.splitright = true
opt.splitkeep = "screen"

-- Case-insensitive searches become case-sensitive when you type capitals.
opt.ignorecase = true
opt.smartcase = true
opt.incsearch = true
opt.hlsearch = true
opt.inccommand = "split"

-- Expose tabs and trailing spaces without marking every ordinary space.
opt.list = true
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣", extends = "›", precedes = "‹" }

-- Keep undo history across restarts and notice changes from other tools.
opt.undofile = true
opt.undolevels = 10000
opt.swapfile = true
opt.autoread = true
opt.confirm = true
opt.updatetime = 200
opt.timeoutlen = 400
opt.mouse = "a"
opt.termguicolors = true

-- Keep formatting explicit so formatters do not silently replace indentation.
-- LazyVim: <leader>cf formats; <leader>uf toggles automatic formatting.
vim.g.autoformat = false
