# Neovim Motions and Keybindings Guide (Your Config)
This is a practical day-to-day guide based on your current Neovim setup.

## 1. Modes you use constantly
- `Normal` mode: movement, operators, navigation.
- `Insert` mode: typing text.
- `Visual` mode: selecting text.
- `Terminal` mode: interacting with embedded terminals.

Press `Esc` to return to Normal mode.

## 2. Exactly what you asked for
### Move from middle of a line
- Go to beginning of line: `0`
- Go to first non-whitespace char: `^`
- Go to end of line: `$`
- Go to last non-whitespace char: `g_`

### Select a single line
- Select current full line: `V`
- Then use `y` (copy), `d` (delete), `c` (change), `>`/`<` (indent/outdent).

### Start selection at cursor and select to end of line
- Character-wise selection: `v$`
- If you want up to last non-whitespace char: `vg_`

### Start selection at cursor and select to beginning of line
- `v0` (absolute column 1)
- `v^` (first non-whitespace char)

### Move to beginning/end of file
- Beginning of file: `gg`
- End of file: `G`
- Select from cursor to end of file: `vG`
- Select from cursor to beginning of file: `vgg`

## 3. Essential movement (daily coding)
### Character / word / line
- Left/down/up/right: `h`, `j`, `k`, `l`
- Next word start: `w`
- Previous word start: `b`
- End of word: `e`
- Next WORD (space-separated): `W`
- Previous WORD: `B`
- End of WORD: `E`

### Useful in long lines
- Jump by finds in current line: `f<char>`, `t<char>`, `F<char>`, `T<char>`
- Repeat find forward/back: `;`, `,`

### Screen and paragraph movement
- Half-page down/up: `<C-d>`, `<C-u>`
- Full-page down/up: `<C-f>`, `<C-b>`
- Next paragraph/block: `}`
- Previous paragraph/block: `{`

### Line number and file navigation
- Go to line N: `Ngg` or `:N`
- First line: `gg`
- Last line: `G`
- Middle of file: `M` (screen middle), `50%` (file percentage)

## 4. Visual selection patterns you’ll use often
- Character visual mode: `v`
- Line visual mode: `V`
- Block visual mode (column selection): `<C-v>`
- Select inner word: `viw`
- Select around word: `vaw`
- Select inside parentheses/brackets/quotes:
  - `vi(`, `vi[`, `vi{`, `vi"`, `vi'`, ``vi` ``
- Select around same objects:
  - `va(`, `va[`, `va{`, `va"`, `va'`, ``va` ``

## 5. Editing with operators (core Vim skill)
Operators combine with motions/text-objects:
- `d` delete
- `c` change (delete + insert)
- `y` yank (copy)

Examples:
- Delete word: `dw`
- Delete to end of line: `d$`
- Change inside word: `ciw`
- Change inside parentheses: `ci(`
- Yank whole line: `yy`
- Yank to end of line: `y$`
- Delete around quotes: `da"`
- Change around braces: `ca{`

## 6. Search, replace, repeat
- Search forward: `/text`
- Search backward: `?text`
- Next match: `n`
- Previous match: `N`
- Clear search highlight (your mapping): `Esc`

Replace:
- In current line: `:s/old/new/g`
- Whole file: `:%s/old/new/g`
- Confirm each replacement: `:%s/old/new/gc`

Repeat:
- Repeat last change: `.`
- Repeat last macro: `@@`

## 7. Indentation and code formatting
- Indent current line: `>>`
- Outdent current line: `<<`
- Indent selection: `>` (in visual mode)
- Outdent selection: `<` (in visual mode)
- Auto-indent current line: `==`

Your config mappings:
- Format buffer: `<leader>f`
- Format and save: `<leader>fs`
- Convert tabs to spaces: `<leader>ts` (also mapped by ToggleTerm; see conflict note)

## 8. Jumps, marks, and navigation history
- Set mark `a`: `ma`
- Jump to mark line: `'a`
- Jump to exact mark position: `` `a ``
- Jump backward in jumplist: `<C-o>`
- Jump forward in jumplist: `<C-i>`
- Older change location: `g;`
- Newer change location: `g,`

## 9. Your active keybindings (config-specific)
Leader key is `Space`.

### Buffers and windows
- Next buffer: `Tab`
- Previous buffer: `Shift-Tab`
- New buffer: `<leader>b`
- Close buffer: `<leader>x`
- Move window focus: `<C-h>`, `<C-j>`, `<C-k>`, `<C-l>`

### File tree and search
- Toggle Neo-tree: `<C-n>`
- Reveal in Neo-tree: `\`
- Find files: `<leader>sf`
- Live grep: `<leader>sg`
- Search current word: `<leader>sw`
- Search help: `<leader>sh`
- Search keymaps: `<leader>sk`
- Search diagnostics: `<leader>sd`
- Search recent files: `<leader>s.`
- Search open buffers: `<leader><leader>`
- Fuzzy-search current buffer: `<leader>/`
- Search in open files only: `<leader>s/`
- Search Neovim config files: `<leader>sn`

### LSP (available when an LSP attaches)
- Go to definition: `gd`
- Go to declaration: `gD`
- Go to references: `gr`
- Go to implementation: `gI`
- Type definition: `<leader>D`
- Document symbols: `<leader>ds`
- Workspace symbols: `<leader>ws`
- Rename: `<leader>rn`
- Code action: `<leader>ca`
- Toggle inlay hints: `<leader>th`

### Diagnostics
- Previous diagnostic: `[d`
- Next diagnostic: `]d`
- Open diagnostic float: `<leader>e`
- Diagnostics location list: `<leader>q`
- Toggle diagnostic virtual text: `<leader>td`
- Toggle diagnostics panel: `<leader>dp`

### Git (gitsigns)
- Next/prev git hunk: `]c`, `[c`
- Stage hunk: `<leader>hs` (normal/visual)
- Reset hunk: `<leader>hr` (normal/visual)
- Stage buffer: `<leader>hS`
- Undo stage hunk: `<leader>hu`
- Reset buffer: `<leader>hR`
- Preview hunk: `<leader>hp`
- Blame line: `<leader>hb`
- Diff (index/last commit): `<leader>hd`, `<leader>hD`
- Toggle current line blame: `<leader>tb`
- Toggle deleted lines: `<leader>tD`

### Terminal and git UI
- Toggle terminal: `<C-\>`
- Exit terminal mode: `<Esc><Esc>` (also `jk` in toggleterm)
- LazyGit: `<leader>lg` (plugin), `<leader>tg` (toggleterm lazygit)
- Toggle npm start terminal: `<leader>ts`
- Toggle npm test terminal: `<leader>tt`

### Debugging (DAP)
- Toggle breakpoint: `<leader>db`
- Continue: `<leader>dc`
- Step over: `<leader>do`
- Step into: `<leader>di`
- Toggle DAP UI: `<leader>du`

## 10. Insert mode essentials
- Insert before cursor: `i`
- Insert at line start: `I`
- Append after cursor: `a`
- Append at line end: `A`
- Open new line below: `o`
- Open new line above: `O`
- Delete char under cursor: `x`
- Backspace in insert mode: `<BS>`

## 11. Useful text objects (high leverage)
- Inner/around word: `iw`, `aw`
- Inner/around sentence: `is`, `as`
- Inner/around paragraph: `ip`, `ap`
- Inner/around parentheses/brackets/braces/quotes:
  - `i(`, `a(`, `i[`, `a[`, `i{`, `a{`, `i"`, `a"`, `i'`, `a'`

Combine with operators:
- `ciw`, `diw`, `yiw`
- `ci"`, `da(`, `ya{`

## 12. Important mapping conflicts in your config
These keys are defined in more than one place:
- `<leader>dc`: diagnostic-copy mapping and DAP continue.
- `<leader>ts`: tabs-to-spaces mapping and toggleterm npm start.
- `<leader>gav` (Go file): both Go vet and Go alternate vertical split.

If you want, you can keep this guide and I can also create a conflict-free keymap layout file next.
