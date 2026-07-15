return {
  -- Go development tools integration
  {
    "ray-x/go.nvim",
    dependencies = {
      "ray-x/guihua.lua", -- Floating terminal and UI components
      "neovim/nvim-lspconfig",
      "nvim-treesitter/nvim-treesitter",
    },
    config = function()
      require("go").setup({
        -- Disable goimports as we'll use conform.nvim for formatting
        goimports = "gopls",
        fillstruct = "gopls",
        
        -- Tool configurations - using your installed tools
        tools = {
          gopls = "gopls",
          golangci_lint = "golangci-lint", -- If you have it installed
          iferr = "iferr",
          impl = "impl",
          gomodifytags = "gomodifytags",
          gotests = "gotests",
          staticcheck = "staticcheck",
        },
        
        -- LSP configuration
        lsp_cfg = false, -- We handle LSP through our existing setup
        lsp_gofumpt = true,
        lsp_on_attach = false, -- We use our existing on_attach
        
        -- Diagnostic configuration  
        lsp_diag_hdlr = true,
        lsp_diag_underline = true,
        lsp_diag_virtual_text = { space = 0, prefix = "■" },
        lsp_diag_signs = true,
        lsp_diag_update_in_insert = false,
        
        -- Test configurations
        test_runner = "go", -- Use go test command
        run_in_floaterm = false, -- Use our existing terminal integration
        
        -- Build tags
        build_tags = "",
        
        -- Additional UI enhancements
        icons = { breakpoint = "🛑", currentpos = "🔍" },
        
        -- Trouble integration (if you have trouble.nvim)
        trouble = true,
        luasnip = true, -- Enable if you use luasnip
      })
      
      -- Auto commands for Go files
      local go_augroup = vim.api.nvim_create_augroup("GoFormat", { clear = true })
      vim.api.nvim_create_autocmd("BufWritePre", {
        pattern = "*.go",
        callback = function()
          require("go.format").goimports()
        end,
        group = go_augroup,
      })
      
      -- Set up keymaps for Go development
      local function map(mode, lhs, rhs, opts)
        opts = opts or {}
        opts.silent = opts.silent ~= false
        vim.keymap.set(mode, lhs, rhs, opts)
      end
      
      -- Go-specific keymaps (only active in Go files)
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "go",
        callback = function()
          local buf = vim.api.nvim_get_current_buf()
          local function buf_map(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = buf, desc = desc, silent = true })
          end
          
          -- Code generation and modification
          buf_map("n", "<leader>gsj", "<cmd>GoAddTag json<cr>", "Go: Add json struct tags")
          buf_map("n", "<leader>gsy", "<cmd>GoAddTag yaml<cr>", "Go: Add yaml struct tags")
          buf_map("n", "<leader>gst", "<cmd>GoAddTag<cr>", "Go: Add struct tags")
          buf_map("n", "<leader>gsr", "<cmd>GoRmTag<cr>", "Go: Remove struct tags")
          buf_map("n", "<leader>gsf", "<cmd>GoFillStruct<cr>", "Go: Fill struct")
          buf_map("n", "<leader>gse", "<cmd>GoIfErr<cr>", "Go: Add if err")
          buf_map("n", "<leader>gsi", "<cmd>GoImpl<cr>", "Go: Implement interface")
          
          -- Testing
          buf_map("n", "<leader>gtn", "<cmd>GoTestFunc -v<cr>", "Go: Test nearest function")
          buf_map("n", "<leader>gtf", "<cmd>GoTestFile -v<cr>", "Go: Test current file")
          buf_map("n", "<leader>gta", "<cmd>GoTest -v<cr>", "Go: Test all")
          buf_map("n", "<leader>gtc", "<cmd>GoCoverage<cr>", "Go: Test coverage")
          buf_map("n", "<leader>gte", "<cmd>GoTestFunc -s<cr>", "Go: Test nearest (select)")
          buf_map("n", "<leader>gtt", "<cmd>GoAddTest<cr>", "Go: Generate test for function")
          buf_map("n", "<leader>gtT", "<cmd>GoAddAllTest<cr>", "Go: Generate tests for all functions")
          
          -- Building and running
          buf_map("n", "<leader>gbr", "<cmd>GoBuild<cr>", "Go: Build")
          buf_map("n", "<leader>gbR", "<cmd>GoRun<cr>", "Go: Run")
          buf_map("n", "<leader>gbs", "<cmd>GoStop<cr>", "Go: Stop")
          
          -- Code analysis
          buf_map("n", "<leader>gal", "<cmd>GoLint<cr>", "Go: Lint")
          buf_map("n", "<leader>gav", "<cmd>GoVet<cr>", "Go: Vet")
          buf_map("n", "<leader>gac", "<cmd>GoCmt<cr>", "Go: Generate comment")
          
          -- Debugging (integrates with nvim-dap)
          buf_map("n", "<leader>gdd", "<cmd>GoDebug<cr>", "Go: Start debug")
          buf_map("n", "<leader>gdt", "<cmd>GoDbgTest<cr>", "Go: Debug test")
          buf_map("n", "<leader>gds", "<cmd>GoDbgStop<cr>", "Go: Stop debug")
          
          -- Navigation and docs
          buf_map("n", "<leader>goc", "<cmd>GoDeclsDir<cr>", "Go: Declarations in dir")
          buf_map("n", "<leader>goC", "<cmd>GoDecls<cr>", "Go: Declarations")
          buf_map("n", "<leader>god", "<cmd>GoDoc<cr>", "Go: Documentation")
          buf_map("n", "<leader>gop", "<cmd>GoChannelPeers<cr>", "Go: Channel peers")
          buf_map("n", "<leader>gor", "<cmd>GoReferrers<cr>", "Go: Referrers")
          buf_map("n", "<leader>goi", "<cmd>GoImplements<cr>", "Go: Implements")
          
          -- Module management  
          buf_map("n", "<leader>gmm", "<cmd>GoMod tidy<cr>", "Go: Mod tidy")
          buf_map("n", "<leader>gmi", "<cmd>GoMod init<cr>", "Go: Mod init")
          buf_map("n", "<leader>gmg", "<cmd>GoGet<cr>", "Go: Get dependencies")
          
          -- Alternative file (test <-> source)
          buf_map("n", "<leader>gaa", "<cmd>GoAlt<cr>", "Go: Alternate file")
          buf_map("n", "<leader>gav", "<cmd>GoAltV<cr>", "Go: Alternate file (vertical)")
          buf_map("n", "<leader>gas", "<cmd>GoAltS<cr>", "Go: Alternate file (split)")
        end,
      })
    end,
    event = { "CmdlineEnter" },
    ft = { "go", "gomod" },
    build = ':lua require("go.install").update_all_sync()', -- Update binaries when needed
  },
  
  -- Enhanced Go LSP configuration
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      -- Enhance the existing gopls configuration
      local servers = require("custom.lsp_conf.lsp_servers")
      servers.gopls = vim.tbl_deep_extend("force", servers.gopls or {}, {
        settings = {
          gopls = {
            analyses = {
              unusedparams = true,
              shadow = true,
              fieldalignment = true,
              nilness = true,
              unusedwrite = true,
              useany = true,
            },
            staticcheck = true,
            gofumpt = true,
            codelenses = {
              gc_details = false,
              generate = true,
              regenerate_cgo = true,
              run_govulncheck = true,
              test = true,
              tidy = true,
              upgrade_dependency = true,
              vendor = true,
            },
            hints = {
              assignVariableTypes = true,
              compositeLiteralFields = true,
              compositeLiteralTypes = true,
              constantValues = true,
              functionTypeParameters = true,
              parameterNames = true,
              rangeVariableTypes = true,
            },
            usePlaceholders = true,
            completeUnimported = true,
            directoryFilters = { "-.git", "-.vscode", "-.idea", "-.vscode-test", "-node_modules" },
            semanticTokens = true,
            -- Experimental features
            experimentalPostfixCompletions = true,
            experimentalUseInvalidMetadata = true,
          },
        },
        init_options = {
          usePlaceholders = true,
        },
        on_attach = function(client, bufnr)
          -- Enable inlay hints for Go files
          if client.server_capabilities.inlayHintProvider then
            vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
          end
          
          -- Code lens
          if client.server_capabilities.codeLensProvider then
            vim.api.nvim_create_autocmd({ "BufEnter", "CursorHold", "InsertLeave" }, {
              buffer = bufnr,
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
        end,
      })
    end,
  },
  
  -- Go treesitter configuration
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, {
        "go",
        "gomod",
        "gowork",
        "gosum",
      })
    end,
  },
  
  -- Go debugging enhancement (extends existing debug.lua)
  {
    "leoluz/nvim-dap-go", 
    ft = "go",
    dependencies = {
      "mfussenegger/nvim-dap",
    },
    config = function()
      require("dap-go").setup({
        dap_configurations = {
          {
            type = "go",
            name = "Attach remote",
            mode = "remote",
            request = "attach",
          },
        },
        delve = {
          path = "dlv", -- Use your installed dlv
          initialize_timeout_sec = 20,
          port = "${port}",
          args = {},
          build_flags = "",
          detached = vim.fn.has("win32") == 0,
          cwd = nil,
        },
      })
      
      -- Additional Go debug keymaps
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "go",
        callback = function()
          local buf = vim.api.nvim_get_current_buf()
          vim.keymap.set("n", "<leader>dgt", function()
            require("dap-go").debug_test()
          end, { buffer = buf, desc = "Debug Go test" })
          
          vim.keymap.set("n", "<leader>dgl", function()
            require("dap-go").debug_last_test()
          end, { buffer = buf, desc = "Debug last Go test" })
        end,
      })
    end,
  },
  
  -- Optional: Go-specific snippets
  {
    "L3MON4D3/LuaSnip",
    optional = true,
    dependencies = {
      {
        "rafamadriz/friendly-snippets",
        config = function()
          require("luasnip.loaders.from_vscode").lazy_load({ paths = { "./snippets" } })
        end,
      },
    },
  },
}
