local odinfmt = require("conform.formatters.odinfmt")
return {
	{ -- Autoformatting
		"stevearc/conform.nvim",
		event = { "BufWritePre" },
		cmd = { "ConformInfo" },
		keys = {
			{
				"<leader>f",
				function()
					require("conform").format({ async = true, lsp_format = "fallback" })
				end,
				mode = "",
				desc = "[f]ormat buffer",
			},
			-- Add a key binding to format and save in one action
			{
				"<leader>fs",
				function()
					require("conform").format({ async = false, lsp_format = "fallback" })
					vim.cmd("write")
				end,
				mode = "n",
				desc = "[f]ormat and [s]ave buffer",
			},
		},
		opts = {
			-- Don't display error notifications (optional)
			notify_on_error = false,

			-- Format on save with specific settings
			format_on_save = function(bufnr)
				-- Skip formatting for certain files based on size or location
				local filepath = vim.api.nvim_buf_get_name(bufnr)
				local filesize = vim.fn.getfsize(filepath)

				-- Skip large files and files in node_modules, dist, or build directories
				if
					filesize > 100000 -- 100KB
					or filepath:match("node_modules")
					or filepath:match("dist")
					or filepath:match("build")
				then
					return false
				end

				-- Disable format on save for languages that don't have standardized styles
				local disable_filetypes = { c = true, cpp = true }
				local lsp_format_opt = "fallback"

				if disable_filetypes[vim.bo[bufnr].filetype] then
					lsp_format_opt = "never"
				end

				return {
					timeout_ms = 1000, -- Increased timeout for larger JS/TS files
					lsp_format = lsp_format_opt,
				}
			end,

			-- Formatter configurations for different file types
			formatters_by_ft = {
				-- Go files - using gofmt (matches our autocmd setup)
				go = { "gofmt" },

				odin = { "odinfmt" },

				-- JavaScript and TypeScript
				javascript = { "prettierd", "prettier", "eslint_d", stop_after_first = true },
				typescript = { "prettierd", "prettier", "eslint_d", stop_after_first = true },

				-- React JSX/TSX
				javascriptreact = { "prettierd", "prettier", "eslint_d", stop_after_first = true },
				typescriptreact = { "prettierd", "prettier", "eslint_d", stop_after_first = true },

				-- Next.js specific (same as React)
				["javascript.next"] = { "prettierd", "prettier", "eslint_d", stop_after_first = true },
				["typescript.next"] = { "prettierd", "prettier", "eslint_d", stop_after_first = true },

				-- CSS/SCSS
				css = { "prettierd", "prettier", stop_after_first = true },
				scss = { "prettierd", "prettier", stop_after_first = true },

				-- HTML
				html = { "prettierd", "prettier", stop_after_first = true },

				-- JSON
				json = { "prettierd", "prettier", stop_after_first = true },
				jsonc = { "prettierd", "prettier", stop_after_first = true },

				-- Markdown (documentation)
				markdown = { "prettierd", "prettier", stop_after_first = true },

				-- Other languages you might use in a JS/React project
				lua = { "stylua" },
				python = { "isort", "black" },
			},

			-- Formatter-specific settings
			formatters = {
				-- Go formatters using your installed tools
				gofmt = {
					command = "gofmt",
					args = { "-w", "$FILENAME" },
				},
				goimports = {
					command = "goimports",
					args = { "$FILENAME" },
					stdin = true,
				},
				gofumpt = {
					command = "gofumpt",
					args = { "$FILENAME" },
					stdin = true,
				},
				golines = {
					command = "golines",
					args = { "--max-len=88", "--tab-len=2", "$FILENAME" },
					stdin = true,
				},
				prettier = {
					-- Prefer local installation of prettier
					command = function()
						return vim.fn.executable("./node_modules/.bin/prettier") == 1 and "./node_modules/.bin/prettier"
							or "prettier"
					end,
					-- Add any prettier specific options
					args = { "--stdin-filepath", "$FILENAME" },
				},
				prettierd = {
					-- Prefer local installation of prettierd for better performance
					command = function()
						return vim.fn.executable("./node_modules/.bin/prettierd") == 1
								and "./node_modules/.bin/prettierd"
							or "prettierd"
					end,
				},
				eslint_d = {
					-- Prefer local installation of eslint_d
					command = function()
						return vim.fn.executable("./node_modules/.bin/eslint_d") == 1 and "./node_modules/.bin/eslint_d"
							or "eslint_d"
					end,
					-- Format with eslint when needed
					args = { "--fix-to-stdout", "--stdin", "--stdin-filename", "$FILENAME" },
				},
			},
		},
		-- Additional setup
		config = function(_, opts)
			local conform = require("conform")

			-- Setup with the options
			conform.setup(opts)

			-- Create a command to see available formatters for current buffer
			vim.api.nvim_create_user_command("FormattersInfo", function()
				local formatters = conform.list_formatters_for_buffer()
				if #formatters == 0 then
					vim.notify("No formatters available for this buffer", vim.log.levels.INFO)
					return
				end

				local msg = "Available formatters for " .. vim.bo.filetype .. ":\n"
				for _, formatter in ipairs(formatters) do
					local status = formatter.available and "✓" or "✗"
					msg = msg .. status .. " " .. formatter.name .. "\n"
				end

				vim.notify(msg, vim.log.levels.INFO)
			end, {})
		end,
	},
}
