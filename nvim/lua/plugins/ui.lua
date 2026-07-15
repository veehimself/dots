-- UI and visual enhancement plugins
return {
  -- Theme
  require("kickstart.plugins.catppuccin"),
  
  -- Status line
  require("custom.plugins.lualine"),
  
  -- Buffer line
  require("custom.plugins.bufferline"),
  
  -- Icons
  require("custom.plugins.mini_icons"),
  
  -- Terminal
  require("custom.plugins.toggleterm"),
  
  -- Git integration UI
  require("custom.plugins.lazygit"),

  -- Special file type support
  require("custom.plugins.typr"),
  require("custom.plugins.mdx"),
}
