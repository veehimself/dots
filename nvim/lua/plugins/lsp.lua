-- LSP and development tools configuration
return {
  -- Lua development
  {
    "folke/lazydev.nvim",
    ft = "lua",
    opts = {
      library = {
        { path = "luvit-meta/library", words = { "vim%.uv" } },
      },
    },
  },
  { "Bilal2453/luvit-meta", lazy = true },
  { "b0o/SchemaStore.nvim", lazy = true },

  -- Main LSP configuration
  require("custom.plugins.lsp"),

  -- Formatting and linting
  require("custom.plugins.conform"),
  require("kickstart.plugins.lint"),

  -- Autocompletion
  require("core.autocomplete"),

  -- Web development tools
  require("custom.plugins.webdev"),
  
  -- Go development tools
  require("custom.plugins.golang"),
}
