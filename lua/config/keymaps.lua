-- Loaded on VeryLazy, on top of LazyVim's defaults:
-- https://www.lazyvim.org/keymaps
local map = vim.keymap.set

-- Either order, since kj is an easy typo for jk.
map("i", "jk", "<Esc>", { desc = "Exit insert mode" })
map("i", "kj", "<Esc>", { desc = "Exit insert mode" })
