return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    keys = {
      { "<leader>e", "<cmd>Neotree toggle<cr>", desc = "Toggle project tree" },
      { "<leader>E", "<cmd>Neotree reveal<cr>", desc = "Reveal current file in tree" },
    },
    opts = {
      close_if_last_window = true,
      filesystem = { filtered_items = { hide_dotfiles = false, hide_gitignored = true } },
      window = { width = 32, mappings = { ["h"] = "close_node", ["l"] = "open" } },
    },
  },
}
