-- Language servers without a LazyVim extra. Python, TypeScript, JSON, YAML and
-- C/C++ come from the lang extras in lazyvim.json (enable more with :LazyExtras),
-- which also set up their formatters, linters and treesitter parsers.
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        bashls = {},
        html = {},
        cssls = {},
      },
    },
  },
}
