return {
  -- Completion: <CR> accepts, documentation pops up after 250 ms, ghost text
  -- previews the selected item.
  {
    "saghen/blink.cmp",
    opts = {
      keymap = {
        preset = "default",
        ["<CR>"] = { "accept", "fallback" },
      },
      appearance = { nerd_font_variant = "mono" },
      sources = {
        default = { "lsp", "path", "snippets", "buffer" },
        providers = {
          lsp = { fallbacks = { "snippets", "buffer" } },
          buffer = { min_keyword_length = 3 },
        },
      },
      fuzzy = { implementation = "prefer_rust_with_warning" },
      completion = {
        menu = {
          border = "rounded",
          draw = { columns = { { "kind_icon" }, { "label", "label_description", gap = 1 } } },
        },
        documentation = { auto_show = true, auto_show_delay_ms = 250, window = { border = "rounded" } },
        ghost_text = { enabled = true },
      },
      signature = { enabled = true, window = { border = "rounded" } },
    },
  },

  -- Auto-close and auto-rename HTML/JSX tags.
  {
    "windwp/nvim-ts-autotag",
    ft = { "html", "javascript", "javascriptreact", "typescript", "typescriptreact", "vue", "xml" },
    opts = {
      opts = {
        enable_close = true,
        enable_rename = true,
        enable_close_on_slash = true,
      },
    },
  },
}
