-- Python-specific completion enhancements
-- This module provides additional configuration for Python class completions

local M = {}

-- Setup function to enhance Python completion
function M.setup()
  -- Create an autocmd group for Python completion enhancements
  local group = vim.api.nvim_create_augroup("PythonCompletion", { clear = true })
  
  -- Enhanced completion for Python files
  vim.api.nvim_create_autocmd("FileType", {
    group = group,
    pattern = "python",
    callback = function(args)
      local bufnr = args.buf
      
      -- Override completion item processing for Python files
      local original_handler = vim.lsp.handlers['textDocument/completion']
      vim.lsp.handlers['textDocument/completion'] = function(err, result, ctx, config)
        if result and result.items and vim.api.nvim_buf_get_option(bufnr, 'filetype') == 'python' then
          for _, item in ipairs(result.items) do
            -- Process class completions (kind 7 = Class)
            if item.kind == 7 then
              -- Modify the insert text to include parentheses and cursor position
              local label = item.label or item.insertText or ""
              if not string.match(label, "%($") and not string.match(item.insertText or "", "%($") then
                -- Use snippet format for proper cursor positioning
                item.insertText = label .. "($0)"
                item.insertTextFormat = 2 -- Snippet format
                
                -- Also update the display text
                if not string.match(item.label or "", "%(") then
                  item.label = (item.label or "") .. "()"
                end
              end
            end
          end
        end
        
        return original_handler(err, result, ctx, config)
      end
    end,
  })
  
  -- Additional Python-specific settings
  vim.api.nvim_create_autocmd("FileType", {
    group = group,
    pattern = "python",
    callback = function()
      -- Set up buffer-local completion settings
      vim.opt_local.completeopt = "menu,menuone,noselect"
      
      -- Python-specific completion keymaps
      local opts = { buffer = true, silent = true }
      
      -- Enhanced Tab behavior for Python class completions
      vim.keymap.set("i", "<Tab>", function()
        local cmp = require("cmp")
        if cmp.visible() then
          local entry = cmp.get_selected_entry()
          if entry and entry.completion_item.kind == 7 then -- Class
            -- Special handling for class completions
            cmp.confirm({ select = true })
            return
          else
            cmp.select_next_item()
            return
          end
        end
        return "<Tab>"
      end, { expr = true, buffer = true })
    end,
  })
end

return M
