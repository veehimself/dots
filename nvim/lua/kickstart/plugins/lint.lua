return {
  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      local lint = require("lint")

      -- Configure linters for different file types
      lint.linters_by_ft = {
        -- JavaScript and TypeScript linting
        javascript = { "eslint" },
        typescript = { "eslint" },

        -- JSX/TSX (React) linting
        javascriptreact = { "eslint" },
        typescriptreact = { "eslint" },

        -- CSS/SCSS linting
        -- css = { "stylelint" },
        -- scss = { "stylelint" },

        -- JSON linting
        json = { "jsonlint" },

        -- Markdown linting (for documentation)
        markdown = { "markdownlint" },
      }

      -- Custom configuration for ESLint
      -- This allows ESLint to find the right configuration file in your project
      lint.linters.eslint.args = {
        "--format",
        "json",
        "--no-warn-ignored",
      }

      -- Updated Stylelint configuration
      -- lint.linters.stylelint.args = {
      --   "--stdin", -- Read from stdin
      --   "--stdin-filename",
      --   "$FILENAME",
      --   "--formatter",
      --   "json",
      --   "--cache",
      --   "--allow-empty-input",
      -- }

      -- Make sure Stylelint uses the right command
      -- lint.linters.stylelint.cmd = function()
      --   -- Try to use local project stylelint first, fall back to global
      --   local local_stylelint = vim.fn.getcwd() .. "/node_modules/.bin/stylelint"
      --   if vim.fn.executable(local_stylelint) == 1 then
      --     return local_stylelint
      --   else
      --     return "stylelint"
      --   end
      -- end

      -- Function to only lint when a relevant file is found
      local function try_lint()
        -- Skip linting for certain patterns like node_modules, dist, etc.
        local bufname = vim.api.nvim_buf_get_name(0)
        if bufname:match("node_modules") or bufname:match("dist") or bufname:match(".git") then
          return
        end

        lint.try_lint()
      end

      -- Create autocommand which carries out the actual linting
      local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })
      vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
        group = lint_augroup,
        callback = function()
          -- Debounce linting to avoid excessive CPU usage
          -- This runs the linting 300ms after the last event
          local timer = vim.loop.new_timer()
          timer:start(
            300,
            0,
            vim.schedule_wrap(function()
              try_lint()
              timer:close()
            end)
          )
        end,
      })

      -- Add keymapping to manually trigger linting
      vim.keymap.set("n", "<leader>ll", function()
        lint.try_lint()
        vim.notify("Linting complete", vim.log.levels.INFO)
      end, { desc = "Trigger linting for current file" })

      -- Show linting status in statusline (optional)
      -- You can add this to your statusline configuration
      _G.LintStatus = function()
        local lint_stats = vim.diagnostic.count(0, { severity = { min = vim.diagnostic.severity.HINT } })
        if lint_stats > 0 then
          return string.format(" %d", lint_stats)
        end
        return ""
      end
    end,
  },
}
