return {
	{
		"saghen/blink.cmp",
		event = "InsertEnter",
		version = "1.10.2",
		dependencies = {
			{
				"L3MON4D3/LuaSnip",
				build = (function()
					if vim.fn.has("win32") == 1 or vim.fn.executable("make") == 0 then
						return
					end
					return "make install_jsregexp"
				end)(),
				dependencies = {
					{
						"rafamadriz/friendly-snippets",
						config = function()
							require("luasnip.loaders.from_vscode").lazy_load()
						end,
					},
				},
			},
		},

		opts = {
			snippets = { preset = "luasnip" },

			keymap = {
				preset = "none",
				["<C-b>"] = { "scroll_documentation_up", "fallback" },
				["<C-f>"] = { "scroll_documentation_down", "fallback" },
				["<C-Space>"] = { "show", "fallback" },
				["<C-y>"] = { "select_and_accept" },
				["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
				["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
				["<C-l>"] = { "snippet_forward", "fallback" },
				["<C-h>"] = { "snippet_backward", "fallback" },
				["<Esc>"] = { "hide", "fallback" },

				-- Only confirm when an item is explicitly selected.
				-- With preselect = false, CR with nothing selected just creates a newline.
				["<CR>"] = {
					function(cmp)
						if cmp.is_visible() and cmp.get_selected_item() ~= nil then
							return cmp.accept()
						end
					end,
					"fallback",
				},
			},

			completion = {
				accept = {
					auto_brackets = {
						enabled = true,
						-- Disable semantic token resolution for Python.
						-- basedpyright semantic tokens mark a class as "class" type which
						-- blink misreads as non-callable and skips the brackets.
						-- With this blocked, blink falls back to kind_resolution (kind=7 Class)
						-- which correctly adds (). basedpyright also sends "MyClass($0)" as a
						-- snippet via completeFunctionParens so there's a second signal too.
						semantic_token_resolution = {
							enabled = true,
							blocked_filetypes = { "python" },
						},
					},
				},

				list = { selection = { preselect = false } },

				menu = {
					draw = {
						columns = {
							{ "label", "label_description", gap = 1 },
							{ "kind_icon", "source_name" },
						},
					},
				},

				documentation = {
					auto_show = true,
					auto_show_delay_ms = 200,
				},
			},

			sources = {
				default = { "lazydev", "lsp", "path", "snippets", "buffer" },
				providers = {
					lazydev = {
						name = "LazyDev",
						module = "lazydev.integrations.blink",
						score_offset = 100,
					},
				},
			},
		},

		-- python-completion.lua was written for nvim-cmp internals.
		-- Calling it here causes silent errors and option overrides that
		-- break blink's bracket insertion — removed entirely.
		config = function(_, opts)
			require("blink.cmp").setup(opts)
		end,
	},
}
