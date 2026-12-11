local colors = {
  color1   = '#db6565',
  color2   = '#3b3139',
  color3   = '#d197d9',
  color4   = '#c9c3c9',
  color5   = '#4f444d',
  color6   = '#191319',
  color8   = '#f9a959',
  color9   = '#c9c3c9',
  color10  = '#71a7d1',
  color13  = '#a5c261',
}

local function mode_color()
  local mode = vim.fn.mode(1)
  if mode == 'no' or mode == 'nov' or mode == 'noV' or mode == 'no\22' then
    return { fg = colors.color6, bg = colors.color8, gui = 'bold' }
  end
  return nil
end

require('lualine').setup {
  options = {
    theme = {
      visual = {
        a = { fg = colors.color6, bg = colors.color3, gui = 'bold' },
        b = { fg = colors.color4, bg = colors.color5 },
      },
      replace = {
        a = { fg = colors.color6, bg = colors.color8, gui = 'bold' },
        b = { fg = colors.color4, bg = colors.color5 },
      },
      inactive = {
        c = { fg = colors.color4, bg = colors.color2 },
        a = { fg = colors.color4, bg = colors.color5, gui = 'bold' },
        b = { fg = colors.color4, bg = colors.color5 },
      },
      normal = {
        c = { fg = colors.color9, bg = colors.color2 },
        a = { fg = colors.color6, bg = colors.color1, gui = 'bold' },
        b = { fg = colors.color4, bg = colors.color5 },
      },
      insert = {
        a = { fg = colors.color6, bg = colors.color13, gui = 'bold' },
        b = { fg = colors.color4, bg = colors.color5 },
      },
      command = {
        a = { fg = colors.color6, bg = colors.color10, gui = 'bold' },
      }
    },
    component_separators = { left = '', right = ''},
    section_separators = { left = '', right = ''}
  },
  sections = {
    lualine_a = {
      {
        'mode',
        color = mode_color,
      }
    },
    lualine_b = {},
    lualine_c = {
      {
        'filename',
        newfile_status = true,
        symbols = {
          modified = ' ',
          readonly = '󰌾 ',
          unnamed = ' ',
          newfile = ' '
        }
      }
    },
    lualine_x = {},
    lualine_y = {'progress'},
    lualine_z = {
      {
        'location',
        color = mode_color
      }
    }
  }
}

