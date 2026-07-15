return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = {
    options = {
      icons_enabled = true,
      theme = "auto",
      component_separators = { left = "", right = "" },
      section_separators = { left = "", right = "" },
      disabled_filetypes = {
        statusline = {},
        winbar = {},
      },
      ignore_focus = {},
      always_divide_middle = true,
      always_show_tabline = true,
      globalstatus = false,
      refresh = {
        statusline = 100,
        tabline = 100,
        winbar = 100,
      },
    },
    sections = {
      lualine_a = { "mode" },
      lualine_b = { "branch", "diff", "diagnostics" },
      lualine_c = {
        {
          function()
            local filename = vim.fn.expand('%:t')
            if filename == '' then
              filename = '[No Name]'
            end
            
            -- Get filetype icon
            local buf_ft = vim.bo.filetype
            local icon = require('nvim-web-devicons').get_icon_by_filetype(buf_ft) or ''
            
            -- Add modified indicator
            local modified = vim.bo.modified and ' ●' or ''
            local readonly = vim.bo.readonly and ' 🔒' or ''
            
            return icon .. ' ' .. filename .. modified .. readonly
          end,
          color = { gui = 'bold' },
        },
      },
      lualine_x = { "encoding", "fileformat", "filetype" },
      lualine_y = { "progress" },
      lualine_z = { "location" },
    },
    inactive_sections = {
      lualine_a = {},
      lualine_b = {},
      lualine_c = {
        {
          function()
            local filename = vim.fn.expand('%:t')
            if filename == '' then
              filename = '[No Name]'
            end
            
            -- Get filetype icon
            local buf_ft = vim.bo.filetype
            local icon = require('nvim-web-devicons').get_icon_by_filetype(buf_ft) or ''
            
            return icon .. ' ' .. filename
          end,
        },
      },
      lualine_x = { "location" },
      lualine_y = {},
      lualine_z = {},
    },
    tabline = {},
    winbar = {},
    inactive_winbar = {},
    extensions = {},
  },
}
