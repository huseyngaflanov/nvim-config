local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = {
    { "LazyVim/LazyVim", import = "lazyvim.plugins" },
    -- this config's own plugins and overrides (lua/plugins/*.lua)
    { import = "plugins" },
  },
  defaults = {
    -- Only LazyVim's plugins lazy-load by default; specs here load at startup
    -- unless they set an event, ft, cmd or keys.
    lazy = false,
    -- Track each plugin's latest commit; lazy-lock.json pins what is installed.
    version = false,
  },
  install = { colorscheme = { "tokyonight", "habamax" } },
  -- Check for plugin updates in the background without notifying.
  checker = { enabled = true, notify = false },
  performance = {
    rtp = {
      -- Built-in plugins this config never uses.
      disabled_plugins = {
        "gzip",
        "tarPlugin",
        "tohtml",
        "tutor",
        "zipPlugin",
      },
    },
  },
})
