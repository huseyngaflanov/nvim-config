-- Omarchy integration: every theme Omarchy can switch to, plus live reloading
-- when the system theme changes. Loaded only on machines with Omarchy
-- installed; elsewhere the colorscheme comes from plugins/theme.lua alone.
if vim.fn.isdirectory(vim.fn.expand("~/.local/share/omarchy")) == 0 then
  return {}
end

local function theme(repo, extra)
  return vim.tbl_extend("force", { repo, lazy = true, priority = 1000 }, extra or {})
end

return {
  -- Omarchy 4 generates most theme specs from default/themed/neovim.lua.tpl on
  -- top of aether, so the single-theme plugins below (ethereal, vantablack,
  -- white, monokai-pro, miasma) are only reached by Omarchy 3.8, which ships a
  -- neovim.lua per theme. Keep them until 3.8 is out of support.
  theme("ribru17/bamboo.nvim"),
  -- Name and branch must match Omarchy 4's generated theme spec
  -- (default/themed/neovim.lua.tpl). lazy merges specs by url and lets an
  -- explicit name rename the merged plugin, so a bare "bjarneo/aether.nvim"
  -- here builds the cache into lazy/aether.nvim while every aether-themed
  -- Omarchy 4 install renames it to lazy/aether at runtime -- a directory the
  -- package never shipped. That cost a network clone on first launch, and the
  -- theme fell back to tokyonight until nvim was restarted.
  theme("bjarneo/aether.nvim", { branch = "v3", name = "aether" }),
  theme("bjarneo/ethereal.nvim"),
  theme("bjarneo/hackerman.nvim"),
  theme("bjarneo/vantablack.nvim"),
  theme("bjarneo/white.nvim"),
  theme("catppuccin/nvim", { name = "catppuccin" }),
  theme("neanias/everforest-nvim"),
  theme("kepano/flexoki-neovim"),
  theme("ellisonleao/gruvbox.nvim"),
  theme("rebelot/kanagawa.nvim"),
  theme("tahayvr/matteblack.nvim"),
  theme("loctvl842/monokai-pro.nvim"),
  theme("EdenEast/nightfox.nvim"),
  theme("rose-pine/neovim", { name = "rose-pine" }),
  theme("ficcdaf/ashen.nvim"),
  theme("folke/tokyonight.nvim"),
  theme("OldJobobo/miasma.nvim"),
  theme("OldJobobo/retro-82.nvim"),
  theme("omacom-io/lumon.nvim"),

  -- Reapply plugins/theme.lua when Omarchy rewrites it (lazy fires LazyReload).
  {
    name = "theme-hotreload",
    dir = vim.fn.stdpath("config"),
    lazy = false,
    priority = 1000,
    config = function()
      vim.api.nvim_create_autocmd("User", {
        pattern = "LazyReload",
        callback = function()
          package.loaded["plugins.theme"] = nil

          vim.schedule(function()
            local ok, theme_spec = pcall(require, "plugins.theme")
            if not ok then
              return
            end

            local theme_plugin_name
            for _, spec in ipairs(theme_spec) do
              if spec[1] and spec[1] ~= "LazyVim/LazyVim" then
                theme_plugin_name = spec.name or spec[1]
                break
              end
            end

            vim.cmd("highlight clear")
            if vim.fn.exists("syntax_on") then
              vim.cmd("syntax reset")
            end
            -- Light themes set this back themselves.
            vim.o.background = "dark"

            -- Unload the theme plugin's modules to force a full reload.
            local plugins = require("lazy.core.config").plugins
            local theme_plugin = theme_plugin_name and plugins[theme_plugin_name]
            if theme_plugin then
              require("lazy.core.util").walkmods(theme_plugin.dir .. "/lua", function(modname)
                package.loaded[modname] = nil
                package.preload[modname] = nil
              end)
            end

            for _, spec in ipairs(theme_spec) do
              if spec[1] == "LazyVim/LazyVim" and spec.opts and spec.opts.colorscheme then
                local colorscheme = spec.opts.colorscheme

                -- If the old and new theme share a plugin (e.g. generic themes on
                -- aether.nvim), lazy won't rerun setup() on a spec reload and keeps
                -- the old resolved opts, so fully reload it to apply the new opts.
                if theme_plugin and theme_plugin._.loaded then
                  require("lazy.core.loader").reload(theme_plugin)
                else
                  require("lazy.core.loader").colorscheme(colorscheme)
                end

                vim.defer_fn(function()
                  -- Transparency is reapplied by the ColorScheme autocmd in
                  -- config/transparency.lua.
                  pcall(vim.cmd.colorscheme, colorscheme)
                  vim.api.nvim_exec_autocmds("VimEnter", { modeline = false })
                  vim.cmd("redraw!")
                end, 5)
                break
              end
            end
          end)
        end,
      })
    end,
  },
}
