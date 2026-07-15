local servers = {
	-- JavaScript/TypeScript support
	ts_ls = {
		-- Add specific settings for TypeScript server
		settings = {
			typescript = {
				inlayHints = {
					includeInlayParameterNameHints = "all",
					includeInlayParameterNameHintsWhenArgumentMatchesName = false,
					includeInlayFunctionParameterTypeHints = true,
					includeInlayVariableTypeHints = true,
					includeInlayPropertyDeclarationTypeHints = true,
					includeInlayFunctionLikeReturnTypeHints = true,
					includeInlayEnumMemberValueHints = true,
				},
			},
			javascript = {
				inlayHints = {
					includeInlayParameterNameHints = "all",
					includeInlayParameterNameHintsWhenArgumentMatchesName = false,
					includeInlayFunctionParameterTypeHints = true,
					includeInlayVariableTypeHints = true,
					includeInlayPropertyDeclarationTypeHints = true,
					includeInlayFunctionLikeReturnTypeHints = true,
					includeInlayEnumMemberValueHints = true,
				},
			},
		},
	},

	-- ESLint language server for linting
	eslint = {
		settings = {
			-- Help ESLint find the right configuration for each file
			workingDirectory = { mode = "auto" },
			-- Configure to validate more file types
			validate = {
				javascript = true,
				javascriptreact = true,
				typescript = true,
				typescriptreact = true,
				["javascript.jsx"] = true,
				["typescript.tsx"] = true,
			},
			-- Advanced settings for improved performance
			rulesCustomizations = {},
			run = "onType",
			-- Avoid linting node_modules content
			nodePath = "",
		},
		-- Configure ESLint to handle JSX/TSX files
		filetypes = {
			"javascript",
			"javascriptreact",
			"javascript.jsx",
			"typescript",
			"typescriptreact",
			"typescript.tsx",
		},
		-- Let ESLint handle fixes with code actions
		on_attach = function(client, bufnr)
			client.server_capabilities.documentFormattingProvider = false
			client.server_capabilities.documentRangeFormattingProvider = false
		end,
	},

	-- CSS language server for CSS, SCSS, and Less
	cssls = {
		settings = {
			css = {
				validate = true,
			},
			scss = {
				validate = true,
			},
			less = {
				validate = true,
			},
		},
	},

	-- HTML language server for JSX/TSX files
	html = {
		filetypes = { "html", "javascriptreact", "typescriptreact" },
		settings = {
			html = {
				format = {
					templating = true,
					wrapLineLength = 120,
					wrapAttributes = "auto",
				},
				hover = {
					documentation = true,
					references = true,
				},
			},
		},
	},

	-- JSON language server with schema support
	jsonls = {
		settings = {
			json = {
				schemas = require("schemastore").json.schemas(),
				validate = { enable = true },
			},
		},
	},

	-- Tailwind CSS language server
	tailwindcss = {
		filetypes = {
			"html",
			"css",
			"scss",
			"javascript",
			"javascriptreact",
			"typescript",
			"typescriptreact",
		},
		settings = {
			tailwindCSS = {
				experimental = {
					classRegex = {
						"tw`([^`]*)",
						"tw\\.[^`]+`([^`]*)",
						"tw\\(.*?\\).*?`([^`]*)",
						'className="([^"]*)',
						'className={"([^"}]*)',
						'class="([^"]*)',
						{ "cls\\(([^)]*)\\)", '"([^"]*)"' },
					},
				},
				includeLanguages = {
					typescript = "javascript",
					typescriptreact = "javascript",
				},
			},
		},
	},

	-- Emmet support for HTML and JSX
	emmet_ls = {
		filetypes = {
			"html",
			"css",
			"scss",
			"javascript",
			"javascriptreact",
			"typescript",
			"typescriptreact",
		},
	},

	-- Enhanced basedpyright configuration for better Python completion
	-- NOTE: capabilities are set globally by blink.cmp via get_lsp_capabilities()
	-- and merged in lsp.lua - no manual override needed here.
	basedpyright = {
		settings = {
			basedpyright = {
				analysis = {
					autoImportCompletions = true,
					typeCheckingMode = "basic",
					autoSearchPaths = true,
					useLibraryCodeForTypes = true,
					diagnosticMode = "workspace",
				},
			},
			-- completeFunctionParens is a pyright-compat setting.
			-- basedpyright ONLY reads it from python.analysis, not basedpyright.analysis.
			-- This makes "MyClass" complete as "MyClass($0)" (snippet format)
			-- so blink receives an explicit () signal and inserts it on accept.
			python = {
				analysis = {
					completeFunctionParens = true,
				},
			},
		},
	},

	clangd = {},

	-- ols
	ols = {},

	gopls = {
		settings = {
			gopls = {
				-- Enable all analyses
				analyses = {
					unusedparams = true,
					shadow = true,
					fieldalignment = true,
					nilness = true,
					unusedwrite = true,
					useany = true,
					ST1003 = true, -- Mixed or unexported struct field names
					ST1013 = true, -- HTTP request tests with test data
					ST1016 = true, -- Magic numbers
					ST1020 = true, -- "Comments should be complete sentences"
					ST1021 = true, -- "Comments should start with the name of the thing being described"
					ST1022 = true, -- "Comments should be complete sentences"
				},
				-- Use staticcheck integration (works with your installed staticcheck)
				staticcheck = true,
				gofumpt = true,
				-- Enable all available code lenses
				codelenses = {
					gc_details = false, -- Can be noisy
					generate = true,
					regenerate_cgo = true,
					run_govulncheck = true,
					test = true,
					tidy = true,
					upgrade_dependency = true,
					vendor = true,
				},
				-- Enable inlay hints
				hints = {
					assignVariableTypes = true,
					compositeLiteralFields = true,
					compositeLiteralTypes = true,
					constantValues = true,
					functionTypeParameters = true,
					parameterNames = true,
					rangeVariableTypes = true,
				},
				-- Completion settings
				usePlaceholders = true,
				completeUnimported = true,
				-- Performance optimizations
				directoryFilters = {
					"-.git",
					"-.vscode",
					"-.idea",
					"-.vscode-test",
					"-node_modules",
				},
				semanticTokens = true,
				-- Experimental features
				experimentalPostfixCompletions = true,
				experimentalUseInvalidMetadata = true,
				-- Build configuration
				buildFlags = { "-tags=integration,unit" },
				env = {
					GOEXPERIMENT = "rangefunc",
				},
			},
		},
		init_options = {
			usePlaceholders = true,
		},
		-- Custom on_attach to enable Go-specific features
		on_attach = function(client, bufnr)
			-- Enable inlay hints for Go files
			if client.server_capabilities.inlayHintProvider then
				vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
			end

			-- Code lens setup
			if client.server_capabilities.codeLensProvider then
				-- Refresh code lenses on various events
				local codelens_augroup = vim.api.nvim_create_augroup("gopls_codelens", { clear = false })
				vim.api.nvim_create_autocmd({ "BufEnter", "CursorHold", "InsertLeave" }, {
					buffer = bufnr,
					group = codelens_augroup,
					callback = function()
						vim.lsp.codelens.refresh()
					end,
				})

				-- Keymap for running code lens
				vim.keymap.set("n", "<leader>gcl", vim.lsp.codelens.run, {
					buffer = bufnr,
					desc = "Go: Run code lens",
				})
			end

			-- Organize imports on save
			if client.supports_method("textDocument/codeAction") then
				local organize_imports = function()
					local params = vim.lsp.util.make_range_params()
					params.context = { only = { "source.organizeImports" } }
					local result = vim.lsp.buf_request_sync(bufnr, "textDocument/codeAction", params, 3000)
					for cid, res in pairs(result or {}) do
						for _, r in pairs(res.result or {}) do
							if r.edit then
								local enc = (vim.lsp.get_client_by_id(cid) or {}).offset_encoding or "utf-16"
								vim.lsp.util.apply_workspace_edit(r.edit, enc)
							end
						end
					end
				end

				-- Auto-organize imports on save
				local go_augroup = vim.api.nvim_create_augroup("gopls_organize_imports", { clear = false })
				vim.api.nvim_create_autocmd("BufWritePre", {
					pattern = "*.go",
					group = go_augroup,
					callback = organize_imports,
				})
			end
		end,
	},

	zls = {
		cmd = { "zls" },
	},

	-- Lua language server with your existing configuration
	lua_ls = {
		settings = {
			Lua = {
				completion = {
					callSnippet = "Replace",
				},
			},
		},
	},
}

-- Check if schemastore is available, if not, don't use the schemas
if not pcall(require, "schemastore") then
	servers.jsonls = {
		settings = {
			json = {
				validate = { enable = true },
			},
		},
	}
end

return servers
