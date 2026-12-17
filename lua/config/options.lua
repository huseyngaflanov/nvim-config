-- Loaded before lazy.nvim starts. Only settings that differ from LazyVim's
-- defaults live here: https://www.lazyvim.org/configuration/general
require("config.remote_clipboard").setup()
require("config.transparency").setup()

local opt = vim.opt

-- Absolute line numbers only.
opt.relativenumber = false

-- Three-space indentation. Filetype rules and .editorconfig override this
-- where a language or repository requires a different style (e.g. Makefiles).
opt.tabstop = 3
opt.softtabstop = 3
opt.shiftwidth = 3

-- More context above and below the cursor.
opt.scrolloff = 8

-- Preview :substitute matches off-screen in a split.
opt.inccommand = "split"

-- Show tabs and trailing spaces without marking every ordinary space.
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣", extends = "›", precedes = "‹" }

-- Keep formatting explicit so formatters do not silently replace indentation.
-- <leader>cf formats; <leader>uf toggles format-on-save.
vim.g.autoformat = false

-- Python LSP used by the lang.python extra (default: pyright).
vim.g.lazyvim_python_lsp = "basedpyright"
