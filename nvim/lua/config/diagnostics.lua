-- Diagnostics configuration
-- See :help vim.diagnostic for more information

-- Define diagnostic signs with Nerd Font icons
local signs = {
  Error = "󰅚",  -- Error icon
  Warn = "󰀪",   -- Warning icon
  Hint = "󰌶",   -- Hint/lightbulb icon
  Info = "󰋽",   -- Info icon
}

-- Configure diagnostics with modern signs configuration
vim.diagnostic.config({
  virtual_text = {
    -- Use icons in virtual text instead of colored boxes
    prefix = function(diagnostic, i, total)
      local severity = diagnostic.severity
      if severity == vim.diagnostic.severity.ERROR then
        return "󰅚 "
      elseif severity == vim.diagnostic.severity.WARN then
        return "󰀪 "
      elseif severity == vim.diagnostic.severity.HINT then
        return "󰌶 "
      elseif severity == vim.diagnostic.severity.INFO then
        return "󰋽 "
      end
      return "● "
    end,
    -- Show source when available
    source = "if_many",
    spacing = 2,
  },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = signs.Error,
      [vim.diagnostic.severity.WARN] = signs.Warn,
      [vim.diagnostic.severity.HINT] = signs.Hint,
      [vim.diagnostic.severity.INFO] = signs.Info,
    },
  },
  underline = true,
  update_in_insert = false,
  severity_sort = true, -- Sort diagnostics by severity
  float = {
    -- Use icons in floating diagnostic windows
    header = "",
    source = "if_many",
    border = "rounded",
    focusable = false,
    format = function(diagnostic)
      local severity = diagnostic.severity
      local icon = "● "
      if severity == vim.diagnostic.severity.ERROR then
        icon = "󰅚 "
      elseif severity == vim.diagnostic.severity.WARN then
        icon = "󰀪 "
      elseif severity == vim.diagnostic.severity.HINT then
        icon = "󰌶 "
      elseif severity == vim.diagnostic.severity.INFO then
        icon = "󰋽 "
      end
      return icon .. diagnostic.message
    end,
  },
})

-- Ensure signs are properly set for older Neovim versions
-- This is a fallback that also ensures compatibility
for type, icon in pairs(signs) do
  local hl = "DiagnosticSign" .. type
  vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = "" })
end
