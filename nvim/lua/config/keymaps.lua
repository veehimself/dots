-- Keymaps configuration
-- See :help vim.keymap.set() for more information

local keymap = vim.keymap.set

-- Clear highlights on search when pressing <Esc> in normal mode
keymap("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlights" })

-- Buffer navigation
keymap("n", "<Tab>", ":bnext<CR>", { silent = true, desc = "Next buffer" })
keymap("n", "<S-Tab>", ":bprevious<CR>", { silent = true, desc = "Previous buffer" })
keymap("n", "<leader>x", ":Bdelete!<CR>", { silent = true, desc = "Close buffer" })
keymap("n", "<leader>b", "<cmd> enew <CR>", { silent = true, desc = "New buffer" })

-- Window navigation
-- Use CTRL+<hjkl> to switch between windows
keymap("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
keymap("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
keymap("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
keymap("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })

-- Terminal mode navigation
keymap("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- Neo-tree toggle
keymap("n", "<C-n>", "<cmd>Neotree toggle<CR>", { desc = "Toggle Neo-tree" })

-- Diagnostic keymaps
keymap("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostic [Q]uickfix list" })
keymap("n", "<leader>td", function()
  vim.diagnostic.config({ virtual_text = not vim.diagnostic.config().virtual_text })
end, { desc = "[T]oggle [D]iagnostics" })

-- Diagnostics panel toggle and navigation
keymap("n", "<leader>dp", function()
  local trouble = require("trouble")
  trouble.toggle("diagnostics")
end, { desc = "Toggle [D]iagnostics [P]anel" })

-- Copy diagnostic under cursor
keymap("n", "<leader>dc", function()
  local diagnostics = vim.diagnostic.get(0, { lnum = vim.fn.line('.') - 1 })
  if #diagnostics > 0 then
    local message = diagnostics[1].message
    vim.fn.setreg('+', message)
    vim.notify('Diagnostic copied to clipboard: ' .. message, vim.log.levels.INFO)
  else
    vim.notify('No diagnostic found under cursor', vim.log.levels.WARN)
  end
end, { desc = "Copy [D]iagnostic under [C]ursor" })

-- Additional diagnostics navigation
keymap("n", "[d", vim.diagnostic.goto_prev, { desc = "Go to previous [D]iagnostic message" })
keymap("n", "]d", vim.diagnostic.goto_next, { desc = "Go to next [D]iagnostic message" })
keymap("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show diagnostic [E]rror messages" })

-- Convert tabs to spaces in current buffer
keymap("n", "<leader>ts", function()
  -- Save cursor position
  local pos = vim.api.nvim_win_get_cursor(0)
  
  -- Convert tabs to spaces
  vim.cmd([[
    %substitute/\t/  /g
  ]])
  
  -- Restore cursor position
  vim.api.nvim_win_set_cursor(0, pos)
  
  vim.notify("Converted all tabs to spaces!", vim.log.levels.INFO)
end, { desc = "Convert [T]abs to [S]paces" })

-- Disable arrow keys in normal mode (educational)
keymap("n", "<left>", '<cmd>echo "Use h to move!!"<CR>', { desc = "Disabled: use h" })
keymap("n", "<right>", '<cmd>echo "Use l to move!!"<CR>', { desc = "Disabled: use l" })
keymap("n", "<up>", '<cmd>echo "Use k to move!!"<CR>', { desc = "Disabled: use k" })
keymap("n", "<down>", '<cmd>echo "Use j to move!!"<CR>', { desc = "Disabled: use j" })
