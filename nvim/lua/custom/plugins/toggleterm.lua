-- Better terminal integration
return {
  "akinsho/toggleterm.nvim",
  version = "*",
  config = function()
    require("toggleterm").setup({
      size = 20,
      open_mapping = [[<C-\>]],
      hide_numbers = true,
      shade_terminals = true,
      shading_factor = 2,
      start_in_insert = true,
      insert_mappings = true,
      persist_size = true,
      direction = "float",
      close_on_exit = true,
      shell = vim.o.shell,
      float_opts = {
        border = "curved",
        winblend = 0,
        highlights = {
          border = "Normal",
          background = "Normal",
        },
      },
    })

    function _G.set_terminal_keymaps()
      local opts = { noremap = true }
      vim.api.nvim_buf_set_keymap(0, "t", "<esc>", [[<C-\><C-n>]], opts)
      vim.api.nvim_buf_set_keymap(0, "t", "jk", [[<C-\><C-n>]], opts)
      vim.api.nvim_buf_set_keymap(0, "t", "<C-h>", [[<C-\><C-n><C-W>h]], opts)
      vim.api.nvim_buf_set_keymap(0, "t", "<C-j>", [[<C-\><C-n><C-W>j]], opts)
      vim.api.nvim_buf_set_keymap(0, "t", "<C-k>", [[<C-\><C-n><C-W>k]], opts)
      vim.api.nvim_buf_set_keymap(0, "t", "<C-l>", [[<C-\><C-n><C-W>l]], opts)
    end

    -- Set up terminal cursor configuration
    function _G.set_terminal_cursor()
      -- Store original cursor setting when entering toggleterm
      if vim.bo.filetype == "toggleterm" and not vim.b.stored_guicursor then
        vim.b.stored_guicursor = vim.o.guicursor
        -- Set cursor for terminal: blinking vertical line in all modes
        vim.opt.guicursor = "a:ver25-blinkon500-blinkoff500"
      end
    end

    -- Function to reset cursor when leaving terminal
    function _G.reset_cursor_on_exit()
      -- Restore original cursor when leaving toggleterm
      if vim.b.stored_guicursor then
        vim.opt.guicursor = vim.b.stored_guicursor
        vim.b.stored_guicursor = nil
      end
    end

    -- Autocmd for terminal setup (only for toggleterm)
    vim.cmd("autocmd! TermOpen term://* lua set_terminal_keymaps()")

    -- Use proper Lua autocmd API for better error handling
    vim.api.nvim_create_autocmd("FileType", {
      pattern = "toggleterm",
      callback = function()
        set_terminal_cursor()
      end,
    })

    vim.api.nvim_create_autocmd("BufEnter", {
      pattern = "*",
      callback = function()
        if vim.bo.filetype == "toggleterm" then
          set_terminal_cursor()
        end
      end,
    })

    vim.api.nvim_create_autocmd("BufLeave", {
      pattern = "*",
      callback = function()
        if vim.bo.filetype == "toggleterm" then
          reset_cursor_on_exit()
        end
      end,
    })

    -- Also trigger on window enter/leave for better isolation
    vim.api.nvim_create_autocmd("WinEnter", {
      pattern = "*",
      callback = function()
        if vim.bo.filetype == "toggleterm" then
          set_terminal_cursor()
        end
      end,
    })

    vim.api.nvim_create_autocmd("WinLeave", {
      pattern = "*",
      callback = function()
        if vim.bo.filetype == "toggleterm" then
          reset_cursor_on_exit()
        end
      end,
    })

    local Terminal = require("toggleterm.terminal").Terminal

    -- Create specialized terminals
    local lazygit = Terminal:new({
      cmd = "lazygit",
      hidden = true,
      on_open = function()
        if vim.bo.filetype == "toggleterm" then
          set_terminal_cursor()
        end
      end,
    })

    local npm_start = Terminal:new({
      cmd = "npm start",
      hidden = true,
      on_open = function()
        if vim.bo.filetype == "toggleterm" then
          set_terminal_cursor()
        end
      end,
    })

    local npm_test = Terminal:new({
      cmd = "npm test",
      hidden = true,
      on_open = function()
        if vim.bo.filetype == "toggleterm" then
          set_terminal_cursor()
        end
      end,
    })

    function _LAZYGIT_TOGGLE()
      lazygit:toggle()
    end

    function _NPM_START()
      npm_start:toggle()
    end

    function _NPM_TEST()
      npm_test:toggle()
    end

    vim.api.nvim_set_keymap(
      "n",
      "<leader>tg",
      "<cmd>lua _LAZYGIT_TOGGLE()<CR>",
      { noremap = true, silent = true, desc = "ToggleTerm lazygit" }
    )
    vim.api.nvim_set_keymap(
      "n",
      "<leader>ts",
      "<cmd>lua _NPM_START()<CR>",
      { noremap = true, silent = true, desc = "ToggleTerm npm start" }
    )
    vim.api.nvim_set_keymap(
      "n",
      "<leader>tt",
      "<cmd>lua _NPM_TEST()<CR>",
      { noremap = true, silent = true, desc = "ToggleTerm npm test" }
    )
  end,
}
