vim.cmd.colorscheme('base16-espresso')

local function override_bg(group, color)
  local hl = vim.api.nvim_get_hl(0, { name = group })
  hl.bg = color
  hl.link = nil
  vim.api.nvim_set_hl(0, group, hl)
end

local function override_fg(group, color)
  local hl = vim.api.nvim_get_hl(0, { name = group })
  hl.fg = color
  hl.link = nil
  vim.api.nvim_set_hl(0, group, hl)
end

override_bg('Normal', '#191319')
override_bg('NormalFloat', '#191319')
override_bg('EndOfBuffer', '#191319')
override_bg('LineNr', '#191319')
override_bg('CursorLine', '#2d262c')
override_bg('CursorLineNr', '#2d262c')
override_bg('StatusLine', '#3b3139')
override_bg('Visual', '#51434e')
override_bg('Pmenu', '#1e181e')
override_bg('PmenuSel', '#2d262c')
override_bg('Error', '#3b3139')

override_fg('LineNr', '#777777')
override_fg('PmenuSel', '#cccccc')

