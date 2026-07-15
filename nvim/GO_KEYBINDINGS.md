# Go Development Tools - Keybinding Reference

## Code Generation & Modification
- `<leader>gsj` - Add JSON struct tags (gomodifytags)
- `<leader>gsy` - Add YAML struct tags (gomodifytags)
- `<leader>gst` - Add struct tags (gomodifytags)
- `<leader>gsr` - Remove struct tags (gomodifytags)
- `<leader>gsf` - Fill struct (gopls)
- `<leader>gse` - Add if err (iferr)
- `<leader>gsi` - Implement interface (impl)

## Testing
- `<leader>gtn` - Test nearest function (gotests)
- `<leader>gtf` - Test current file (gotests)
- `<leader>gta` - Test all (gotests)
- `<leader>gtc` - Test coverage (gotests)
- `<leader>gte` - Test nearest (select) (gotests)
- `<leader>gtt` - Generate test for function (gotests)
- `<leader>gtT` - Generate tests for all functions (gotests)

## Building & Running
- `<leader>gbr` - Build project
- `<leader>gbR` - Run project
- `<leader>gbs` - Stop execution

## Code Analysis
- `<leader>gal` - Lint with golangci-lint
- `<leader>gav` - Go vet (staticcheck integration)
- `<leader>gac` - Generate comment

## Debugging (uses dlv)
- `<leader>gdd` - Start debug session
- `<leader>gdt` - Debug test
- `<leader>gds` - Stop debug session
- `<leader>dgt` - Debug Go test (nvim-dap integration)
- `<leader>dgl` - Debug last Go test

## Navigation & Documentation
- `<leader>goc` - Declarations in directory
- `<leader>goC` - All declarations
- `<leader>god` - Go documentation
- `<leader>gop` - Channel peers (gopls)
- `<leader>gor` - Find referrers (gopls)
- `<leader>goi` - Show implementations (gopls)

## Module Management
- `<leader>gmm` - go mod tidy
- `<leader>gmi` - go mod init
- `<leader>gmg` - go get dependencies

## File Navigation
- `<leader>gaa` - Alternate file (test ↔ source)
- `<leader>gav` - Alternate file (vertical split)
- `<leader>gas` - Alternate file (horizontal split)

## LSP Features (Available through standard LSP keybinds)
- `gd` - Go to definition
- `gr` - Find references
- `gI` - Go to implementation
- `<leader>D` - Type definition
- `<leader>rn` - Rename symbol
- `<leader>ca` - Code actions
- `<leader>gcl` - Run code lens
- `<leader>th` - Toggle inlay hints

## Formatting (Auto-formats on save)
- Uses `goimports` and `gofumpt` automatically
- `<leader>f` - Format buffer manually
- `<leader>fs` - Format and save

## Tools Integration Status
✅ **dlv** - Delve debugger (integrated with nvim-dap)
✅ **gomodifytags** - Struct tag manipulation
✅ **gopls** - Language server with enhanced configuration
✅ **gotests** - Test generation
✅ **iferr** - Error handling code generation
✅ **impl** - Interface implementation generation
✅ **staticcheck** - Static analysis (integrated with gopls)
✅ **tour** - Go tour (available via :!tour command)

## Additional Features
- **Inlay hints**: Show type information inline
- **Code lenses**: Run tests, tidy modules, etc. directly in editor
- **Auto imports**: Organize imports on save
- **Semantic highlighting**: Enhanced syntax highlighting
- **Error handling**: Quick generation of if err != nil patterns
- **Test coverage**: Visual indication of test coverage

## Installation Notes
The configuration automatically uses your system-installed tools:
- LSP server uses your `gopls` installation
- Debugger uses your `dlv` installation  
- All other tools (`gomodifytags`, `gotests`, `iferr`, `impl`, `staticcheck`) are accessed directly
- Mason will install additional formatters (`goimports`, `gofumpt`, `golines`, `golangci-lint`) if needed

## Getting Started
1. Open any `.go` file
2. All keybindings become active automatically
3. LSP features work immediately with your `gopls` installation
4. Use `<leader>gcl` to run code lenses for quick actions
5. Use `<leader>th` to toggle inlay hints for better type visibility
