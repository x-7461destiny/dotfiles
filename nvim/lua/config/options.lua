-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Neovim runs on the VPS, while WezTerm owns the Windows clipboard.  OSC 52
-- carries yanks through the terminal connection without requiring X11 tools
-- on the VPS.
if vim.fn.has('nvim-0.10') == 1 then
  local osc52 = require('vim.ui.clipboard.osc52')
  vim.g.clipboard = {
    name = 'OSC 52',
    copy = {
      ['+'] = osc52.copy,
      ['*'] = osc52.copy,
    },
    paste = {
      ['+'] = osc52.paste,
      ['*'] = osc52.paste,
    },
  }
  vim.opt.clipboard = 'unnamedplus'
end
