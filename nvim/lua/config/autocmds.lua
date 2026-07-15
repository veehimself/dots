-- Autocommands configuration
-- See :help lua-guide-autocommands for more information

-- Telescope trigger on 'nvim .' or bare 'nvim'
-- vim.api.nvim_create_autocmd("VimEnter", {
-- 	callback = function()
-- 		local arg = vim.fn.expand("%:p")
-- 		local is_dir = vim.fn.isdirectory(arg) ~= 0
-- 		local is_empty = arg == "" or arg == vim.fn.getcwd()
--
-- 		if is_dir or is_empty then
-- 			local buf = vim.api.nvim_get_current_buf()
--
-- 			require("telescope.builtin").find_files({
-- 				attach_mappings = function(prompt_bufnr, map)
-- 					local actions = require("telescope.actions")
-- 					local action_state = require("telescope.actions.state")
--
-- 					local function open_and_clean()
-- 						local selection = action_state.get_selected_entry()
-- 						if selection == nil then
-- 							return
-- 						end
--
-- 						local filepath = selection.path or selection.filename or selection.value or selection[1]
--
-- 						actions.close(prompt_bufnr)
--
-- 						vim.schedule(function()
-- 							-- For bare 'nvim', the initial buf is unnamed & empty
-- 							-- so we repurpose it instead of opening a new one
-- 							if is_empty and vim.api.nvim_buf_is_valid(buf) then
-- 								vim.api.nvim_set_current_buf(buf)
-- 								vim.cmd("edit " .. vim.fn.fnameescape(filepath))
-- 							else
-- 								vim.cmd("edit " .. vim.fn.fnameescape(filepath))
-- 								vim.schedule(function()
-- 									if vim.api.nvim_buf_is_valid(buf) then
-- 										vim.api.nvim_buf_delete(buf, { force = true })
-- 									end
-- 								end)
-- 							end
-- 						end)
-- 					end
--
-- 					map("i", "<CR>", open_and_clean)
-- 					map("n", "<CR>", open_and_clean)
--
-- 					return true
-- 				end,
-- 			})
-- 		end
-- 	end,
-- })

-- Highlight when yanking (copying) text
vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
	callback = function()
		vim.highlight.on_yank()
	end,
})

-- SET DEFAULT INDENTATION: 4 SPACES FOR ALL FILES
vim.api.nvim_create_autocmd({ "BufNewFile", "BufRead", "BufEnter" }, {
	pattern = "*",
	desc = "Set default indentation: 4 spaces",
	callback = function()
		vim.opt_local.expandtab = true
		vim.opt_local.shiftwidth = 4
		vim.opt_local.softtabstop = 4
		vim.opt_local.tabstop = 4
		vim.opt_local.smarttab = true
		vim.opt_local.shiftround = true
	end,
})

-- Specific language overrides
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "lua", "vim" },
	desc = "Lua/Vim files - 2 spaces",
	callback = function()
		vim.opt_local.expandtab = true
		vim.opt_local.shiftwidth = 2
		vim.opt_local.softtabstop = 2
		vim.opt_local.tabstop = 2
		vim.opt_local.smarttab = true
		vim.opt_local.shiftround = true
	end,
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = { "python" },
	desc = "Python files - 4 spaces",
	callback = function()
		vim.opt_local.expandtab = true
		vim.opt_local.shiftwidth = 4
		vim.opt_local.softtabstop = 4
		vim.opt_local.tabstop = 4
		vim.opt_local.smarttab = true
		vim.opt_local.shiftround = true
	end,
})

-- Go files - Use 4 spaces (but follow Go formatting guidelines via gofmt)
vim.api.nvim_create_autocmd("FileType", {
	pattern = "go",
	desc = "Go files - 4 spaces with Go formatting",
	callback = function()
		vim.opt_local.expandtab = true -- Use spaces
		vim.opt_local.shiftwidth = 4 -- 4 spaces per indent
		vim.opt_local.softtabstop = 4 -- 4 spaces for tab key
		vim.opt_local.tabstop = 4 -- Display tabs as 4 spaces
		vim.opt_local.smarttab = true
		vim.opt_local.shiftround = true
	end,
})

-- Auto-format Go files with gofmt on save
vim.api.nvim_create_autocmd("BufWritePre", {
	pattern = "*.go",
	desc = "Format Go files with gofmt before saving",
	callback = function()
		local filename = vim.api.nvim_buf_get_name(0)
		if filename ~= "" and vim.fn.executable("gofmt") == 1 then
			-- Save cursor position
			local pos = vim.api.nvim_win_get_cursor(0)
			-- Run gofmt on the current buffer
			vim.cmd("silent! %!gofmt")
			-- Restore cursor position (gofmt might change it)
			pcall(vim.api.nvim_win_set_cursor, 0, pos)
		end
	end,
})

-- Convert any remaining tabs to spaces after save
vim.api.nvim_create_autocmd("BufWritePost", {
	pattern = { "*.lua", "*.go" },
	desc = "Convert tabs to spaces after saving (enforces spaces-only policy)",
	callback = function()
		local pos = vim.api.nvim_win_get_cursor(0)
		-- Convert tabs to 4 spaces for Go files, 2 spaces for Lua files
		local spaces = vim.bo.filetype == "lua" and "  " or "    "
		vim.cmd("silent! %substitute/\t/" .. spaces .. "/g")
		vim.api.nvim_win_set_cursor(0, pos)
	end,
})

-- Show warning if tabs are detected (all files should use spaces)
vim.api.nvim_create_autocmd("BufReadPost", {
	pattern = "*",
	desc = "Warn about tabs in files (all files should use spaces)",
	callback = function()
		local has_tabs = vim.fn.search("\t", "nw") > 0
		if has_tabs then
			vim.notify("⚠️  This file contains tabs! Use <leader>ts to convert them.", vim.log.levels.WARN)
		end
	end,
})

-- Other language-specific settings can be added here
-- Default: 4 spaces, Go: 4 spaces + gofmt, Lua/Vim: 2 spaces
