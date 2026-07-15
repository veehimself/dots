-- Override vim.notify to completely disable ALL notifications
vim.notify = function(msg, log_level, opts)
  -- Completely disable all notifications - do nothing
end

-- ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗
-- ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║
-- ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║
-- ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║
-- ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║
-- ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝
--
-- Modular Neovim Configuration
-- Based on kickstart.nvim with custom enhancements

-- Load core configuration modules
require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.diagnostics")

-- Bootstrap and configure lazy.nvim
local lazy_config = require("config.lazy")

-- [[ Load plugin configurations ]]
-- Plugins are organized into logical groups for better maintainability
require("lazy").setup({
  -- Import plugin configurations from separate files
  { import = "plugins.core" },      -- Essential plugins (git, which-key, comments, etc.)
  { import = "plugins.editor" },    -- Editor enhancements (treesitter, neo-tree, etc.)
  { import = "plugins.ui" },        -- UI plugins (themes, statusline, bufferline, etc.)
  { import = "plugins.telescope" }, -- Telescope fuzzy finder
  { import = "plugins.lsp" },       -- LSP, formatting, linting, completion
}, lazy_config)

-- the line beneath this is called `modeline`. see `:help modeline`
-- vim: ts=2 sts=2 sw=2 et
