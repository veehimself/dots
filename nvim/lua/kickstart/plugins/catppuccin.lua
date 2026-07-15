return {
  "catppuccin/nvim",
  name = "catppuccin",
  priority = 1000,
  init = function()
    -- Disable the full cursorline highlight
    vim.opt.cursorline = true

    -- Enable line numbers
    vim.opt.number = true
    vim.opt.relativenumber = true

    vim.cmd.colorscheme("catppuccin")
    vim.cmd.hi("Comment gui=none")
  end,
  config = function()
    require("catppuccin").setup({
      flavour = "mocha",
      background = {
        light = "latte",
        dark = "mocha",
      },
      transparent_background = false,
      show_end_of_buffer = false,
      term_colors = false,
      dim_inactive = {
        enabled = false,
        shade = "dark",
        percentage = 0.15,
      },
      no_italic = false,
      no_bold = false,
      no_underline = false,
      styles = {
        comments = { "italic" },
        conditionals = { "italic" },
        loops = {},
        functions = { "italic" },
        keywords = { "italic" },
        strings = {},
        variables = {},
        numbers = {},
        booleans = {},
        properties = {},
        types = {},
        operators = {},
      },
      color_overrides = {},
      custom_highlights = {
        -- Current line number - Peach color with bold
        CursorLineNr = { fg = "#fab387", style = { "bold" } },
        -- Clear the CursorLine highlight to ensure only the number is highlighted
        CursorLine = { bg = "NONE" },
        -- Regular line numbers - Blue color
        LineNr = { fg = "#89b4fa", style = {} },
      },
      default_integrations = true,
      integrations = {
        cmp = true,
        gitsigns = true,
        nvimtree = true,
        noice = true,
        neotree = true,
        treesitter = true,
        notify = false,
        mini = {
          enabled = true,
          indentscope_color = "",
        },
      },
    })
    vim.cmd.colorscheme("catppuccin")
  end,
}
