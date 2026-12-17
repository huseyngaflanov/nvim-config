return {
  -- No startup popups about LazyVim or Neovim news.
  {
    "LazyVim/LazyVim",
    opts = { news = { lazyvim = false, neovim = false } },
  },

  -- No smooth-scrolling animation.
  {
    "folke/snacks.nvim",
    opts = { scroll = { enabled = false } },
  },

  -- Search at the bottom, command line as a centred palette, long messages in a split.
  {
    "folke/noice.nvim",
    opts = { presets = { bottom_search = true, command_palette = true, long_message_to_split = true } },
  },

  -- Let the status line show the terminal background. Lualine's auto theme
  -- paints its middle sections a solid colour, so they are cleared on each theme
  -- it builds (again on every colorscheme change). Mode and position keep theirs.
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      opts.options = opts.options or {}
      opts.options.theme = function()
        local theme = require("lualine.utils.loader").load_theme("auto")
        for _, mode in pairs(theme) do
          for _, section in ipairs({ "b", "c" }) do
            if mode[section] then
              mode[section].bg = "None"
            end
          end
        end
        return theme
      end
    end,
  },
}
