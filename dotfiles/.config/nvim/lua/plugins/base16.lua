require('colorscheme').setup({
  base00 = '#191319', base01 = '#2d262c', base02 = '#51434e', base03 = '#777277',
  base04 = '#777277', base05 = '#c9c3c9', base06 = '#e0e0e0', base07 = '#ffffff',
  base08 = '#d25252', base09 = '#f9a959', base0A = '#ffc66d', base0B = '#a5c261',
  base0C = '#bed6ff', base0D = '#6c99bb', base0E = '#d197d9', base0F = '#f97394'
})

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

override_bg('PmenuSel', '#4d424c')
override_fg('PmenuSel', '#c9c3c9')

