-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Neovim runs on the VPS, while WezTerm owns the Windows clipboard.  OSC 52
-- carries yanks through the terminal connection without requiring X11 tools
-- on the VPS.
if vim.fn.has('nvim-0.10') == 1 then
  local osc52 = require('vim.ui.clipboard.osc52')
  local copy = osc52.copy('+')
  if vim.env.TMUX then
    -- Pass OSC 52 directly to WezTerm through tmux's DCS wrapper.
    copy = function(lines)
      local text = table.concat(lines, '\n')
      vim.api.nvim_ui_send('\027Ptmux;\027\027]52;c;' .. vim.base64.encode(text) .. '\007\027\\')
      -- tmux answers paste requests from its newest buffer.
      vim.system({ 'tmux', 'load-buffer', '-' }, { stdin = text }):wait(1000)
    end
  end
  vim.g.clipboard = {
    name = 'OSC 52',
    copy = {
      ['+'] = copy,
      ['*'] = osc52.copy('*'),
    },
    paste = {
      ['+'] = osc52.paste('+'),
      ['*'] = osc52.paste('*'),
    },
  }
  vim.opt.clipboard = 'unnamedplus'
end
