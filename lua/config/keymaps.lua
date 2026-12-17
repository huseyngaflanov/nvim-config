-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
-- Press j then k quickly in Insert mode to return to Normal mode.
vim.keymap.set("i", "jk", "<Esc>", { desc = "Exit insert mode" })
