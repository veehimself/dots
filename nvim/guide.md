# Neovim Configuration Guide

Welcome to your modular Neovim configuration! This guide will help you understand the structure and make changes to your setup.

## 📁 Configuration Structure

Your Neovim config is now organized in a clean, modular way:

```
~/.config/nvim/
├── init.lua                    # Main entry point
├── guide.md                    # This guide
├── lazy-lock.json             # Plugin version lockfile
├── lua/
│   ├── config/                # Core configuration modules
│   │   ├── autocmds.lua      # Autocommands
│   │   ├── diagnostics.lua   # LSP diagnostics setup
│   │   ├── keymaps.lua       # Key mappings
│   │   ├── lazy.lua          # Lazy.nvim bootstrap
│   │   └── options.lua       # Vim options
│   ├── plugins/              # Plugin configurations (NEW)
│   │   ├── core.lua          # Essential plugins
│   │   ├── editor.lua        # Editor enhancements
│   │   ├── lsp.lua           # LSP and development tools
│   │   ├── telescope.lua     # Telescope fuzzy finder
│   │   └── ui.lua            # UI and visual plugins
│   ├── custom/               # Your custom plugins (EXISTING)
│   │   ├── lsp_conf/
│   │   └── plugins/
│   ├── core/                 # Legacy core files (EXISTING)
│   │   └── ...
│   └── kickstart/            # Kickstart plugins (EXISTING)
│       └── ...
```

## 🚀 Key Features

### Clean Module Structure
- **`config/`**: Core Neovim settings organized by purpose
- **`plugins/`**: Plugin configurations grouped logically
- **Lazy loading**: Optimized startup times with lazy.nvim

### Plugin Organization
- **Core**: Essential functionality (Git, comments, which-key)
- **Editor**: Text editing enhancements (treesitter, file explorer)
- **UI**: Visual improvements (themes, statusline, bufferline)
- **Telescope**: Fuzzy finding and searching
- **LSP**: Language servers, formatting, completion

## 🔧 Making Changes

### Adding New Plugins

#### 1. Simple Plugin Addition
Add to the appropriate file in `lua/plugins/`:

```lua
-- In lua/plugins/core.lua
return {
  -- ... existing plugins ...
  
  -- Add a new plugin
  {
    "plugin-author/plugin-name",
    opts = {
      -- plugin configuration
    },
  },
}
```

#### 2. Plugin with Custom Configuration
```lua
{
  "plugin-author/plugin-name",
  event = "VeryLazy",           -- Lazy loading trigger
  dependencies = {              -- Required dependencies
    "dependency1",
    "dependency2",
  },
  config = function()
    require("plugin-name").setup({
      -- custom configuration
    })
  end,
  keys = {                      -- Keybindings
    { "<leader>x", "<cmd>PluginCommand<cr>", desc = "Description" },
  },
}
```

#### 3. Where to Add Different Types of Plugins
- **Essential tools** → `plugins/core.lua`
- **Editor features** → `plugins/editor.lua`  
- **Visual/UI plugins** → `plugins/ui.lua`
- **Search/navigation** → `plugins/telescope.lua`
- **Development tools** → `plugins/lsp.lua`

### Removing Plugins

1. **From new modular files**: Simply delete the plugin configuration
2. **From existing custom files**: Comment out or delete from `custom/plugins/`
3. **From kickstart files**: Comment out the `require()` line in the appropriate plugin file

### Configuring LSP Servers

#### Adding a New Language Server
Edit `custom/lsp_conf/lsp_servers.lua`:

```lua
return {
  -- ... existing servers ...
  
  -- Add new language server
  your_language_server = {
    filetypes = { "your_language" },
    settings = {
      -- server-specific settings
    },
  },
}
```

#### Common Language Servers
```lua
-- Python
pylsp = {},
-- or
pyright = {},

-- JavaScript/TypeScript  
ts_ls = {},
eslint = {},

-- Rust
rust_analyzer = {},

-- Go
gopls = {},

-- C/C++
clangd = {},
```

### Adding Formatters and Linters

#### Formatters (via conform.nvim)
Edit `custom/plugins/conform.lua`:

```lua
formatters_by_ft = {
  -- ... existing formatters ...
  
  python = { "black", "isort" },
  javascript = { "prettier" },
  rust = { "rustfmt" },
  go = { "gofmt" },
}
```

#### Linters (via nvim-lint)
Edit `kickstart/plugins/lint.lua`:

```lua
linters_by_ft = {
  -- ... existing linters ...
  
  python = { "flake8" },
  javascript = { "eslint" },
}
```

## 🎨 Customizing Appearance

### Changing Theme
Edit `plugins/ui.lua` and modify the theme import:

```lua
-- Change from catppuccin to another theme
require("kickstart.plugins.tokyonight"),  -- Example
```

### Statusline Customization
Your lualine config is in `custom/plugins/lualine.lua`. Common modifications:

```lua
-- Change theme
options = {
  theme = 'auto',  -- or 'gruvbox', 'nord', etc.
},

-- Add/remove components
sections = {
  lualine_a = { 'mode' },
  lualine_b = { 'branch', 'diff', 'diagnostics' },
  lualine_c = { 'filename' },
  -- ... customize as needed
}
```

## ⌨️ Key Mappings

### Adding Custom Keymaps
Edit `config/keymaps.lua`:

```lua
local keymap = vim.keymap.set

-- Add your custom keymaps
keymap("n", "<leader>xx", ":YourCommand<CR>", { desc = "Your command description" })
keymap("v", "<leader>yy", ":AnotherCommand<CR>", { desc = "Another command" })
```

### Current Key Mappings
- `<Space>` - Leader key
- `<Tab>/<S-Tab>` - Next/Previous buffer
- `<C-hjkl>` - Window navigation
- `<C-n>` - Toggle file explorer
- `<leader>sf` - Find files
- `<leader>sg` - Live grep
- `<leader>sh` - Help tags
- And many more! Use `<leader>sk` to search keymaps

## ⚙️ Vim Options

### Modifying Settings
Edit `config/options.lua`:

```lua
local opt = vim.opt

-- Examples of common changes
opt.relativenumber = false    -- Disable relative numbers
opt.wrap = false              -- Disable line wrapping  
opt.scrolloff = 10            -- Change scroll offset
opt.shiftwidth = 2            -- Change indentation width
```

### Language-Specific Settings
Add to `config/autocmds.lua`:

```lua
-- Example: 2-space indentation for JS/TS
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "javascript", "typescript", "json" },
  callback = function()
    vim.opt_local.shiftwidth = 2
    vim.opt_local.tabstop = 2
  end,
})
```

## 🔍 Debugging Configuration

### Check Plugin Status
```vim
:Lazy                    " Plugin manager interface
:Mason                   " LSP/tool installer
:checkhealth             " Neovim health check
:LspInfo                 " LSP status
```

### Common Issues

#### Plugin Not Loading
1. Check for syntax errors in config files
2. Verify plugin name is correct
3. Check lazy-loading conditions

#### LSP Not Working
1. `:LspInfo` to check server status
2. `:Mason` to install missing servers
3. Check `custom/lsp_conf/lsp_servers.lua`

#### Formatter Not Working
1. `:Mason` to install formatter
2. Check `custom/plugins/conform.lua`
3. Use `:ConformInfo` for debugging

### Performance Debugging
```vim
:Lazy profile            " Check plugin load times
:checkhealth lazy        " Lazy.nvim health check
```

## 🔄 Updating and Maintenance

### Update Plugins
```vim
:Lazy update             " Update all plugins
:Lazy sync               " Update and clean
```

### Update Language Servers
```vim
:Mason                   " Open Mason interface
:MasonUpdate             " Update all tools
```

### Backup Configuration
Your config is in `~/.config/nvim/` - consider version control:

```bash
cd ~/.config/nvim
git init
git add .
git commit -m "Initial nvim config"
```

## 📚 Learning Resources

### Neovim Documentation
- `:help` - Built-in help system
- `:help lua-guide` - Lua scripting guide
- `:help vim.keymap.set` - Keymap documentation

### Plugin Documentation
- [lazy.nvim](https://github.com/folke/lazy.nvim) - Plugin manager
- [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) - LSP configuration
- [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) - Fuzzy finder

### Configuration Examples
- [kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim) - Your base config
- [LazyVim](https://github.com/LazyVim/LazyVim) - Advanced example
- [AstroNvim](https://github.com/AstroNvim/AstroNvim) - Feature-rich config

## 🆘 Getting Help

1. **Check built-in help**: `:help <topic>`
2. **Plugin issues**: Check GitHub issues for the specific plugin
3. **Configuration problems**: Review this guide and check for typos
4. **Community**: 
   - Reddit: r/neovim
   - Discord: Neovim Discord server
   - GitHub Discussions: neovim/neovim

---

Happy coding! 🚀

*This configuration is based on kickstart.nvim with modular enhancements for better organization and maintainability.*
