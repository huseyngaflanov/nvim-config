-- See-through backgrounds: the terminal's background shows behind the editor,
-- floats, the file tree and notifications. Reapplied after every colorscheme
-- change, so `:colorscheme <name>` keeps it. Set vim.g.transparent = false in
-- options.lua to turn it off.
local M = {}

M.groups = {
  "Normal",
  "NormalNC",
  "NormalFloat",
  "FloatBorder",
  "Pmenu",
  "Terminal",
  "EndOfBuffer",
  "FoldColumn",
  "Folded",
  "SignColumn",
  "LineNr",
  "CursorLineNr",
  "StatusLine",
  "StatusLineNC",
  "WhichKeyFloat",
  "TelescopeBorder",
  "TelescopeNormal",
  "TelescopePromptBorder",
  "TelescopePromptTitle",
  -- neo-tree
  "NeoTreeNormal",
  "NeoTreeNormalNC",
  "NeoTreeVertSplit",
  "NeoTreeWinSeparator",
  "NeoTreeEndOfBuffer",
  -- nvim-tree
  "NvimTreeNormal",
  "NvimTreeVertSplit",
  "NvimTreeEndOfBuffer",
  -- nvim-notify
  "NotifyINFOBody",
  "NotifyERRORBody",
  "NotifyWARNBody",
  "NotifyTRACEBody",
  "NotifyDEBUGBody",
  "NotifyINFOTitle",
  "NotifyERRORTitle",
  "NotifyWARNTitle",
  "NotifyTRACETitle",
  "NotifyDEBUGTitle",
  "NotifyINFOBorder",
  "NotifyERRORBorder",
  "NotifyWARNBorder",
  "NotifyTRACEBorder",
  "NotifyDEBUGBorder",
  -- The current line goes see-through too, leaving its number to mark it.
  "CursorLine",
}

local function clear_bg(name)
  local ok, hl = pcall(vim.api.nvim_get_hl, 0, { name = name, link = false })
  if ok then
    hl.bg = nil
    vim.api.nvim_set_hl(0, name, hl)
  end
end

function M.apply()
  -- The file tree marks its selection with the cursor line alone, so it keeps
  -- the colour: copy it before CursorLine is cleared.
  local cursorline = vim.api.nvim_get_hl(0, { name = "CursorLine", link = false })
  if cursorline.bg then
    vim.api.nvim_set_hl(0, "NeoTreeCursorLine", { bg = cursorline.bg })
  end

  for _, name in ipairs(M.groups) do
    clear_bg(name)
  end
end

function M.setup()
  vim.api.nvim_create_autocmd("ColorScheme", {
    group = vim.api.nvim_create_augroup("user_transparency", { clear = true }),
    -- Scheduled so it runs after plugins have reacted to the new colorscheme.
    callback = function()
      vim.schedule(function()
        if vim.g.transparent ~= false then
          M.apply()
        end
      end)
    end,
  })
end

return M
