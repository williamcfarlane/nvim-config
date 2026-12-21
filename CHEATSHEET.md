# Neovim Cheat Sheet

`<leader>` = **Space**  ·  `<C-x>` = **Ctrl+x**  ·  Commands starting with `:` are typed in Normal mode, then Enter.  ·  Press `<leader>` and wait for a popup of every leader keymap.

## Modes
| Key | Action |
|---|---|
| `Esc` or `jk` | Back to Normal mode |
| `i` / `a` | Insert before / after cursor |
| `I` / `A` | Insert at start / end of line |
| `o` / `O` | New line below / above and insert |
| `v` / `V` / `<C-v>` | Visual select: characters / lines / block |

## Save & Quit
| Command | Action |
|---|---|
| `:w` | Save |
| `:q` | Quit (refuses if unsaved changes) |
| `:wq` | Save and quit |
| `:q!` | Quit, discard changes |
| `:wa` | Save all open files |
| `:wqa` | Save all and quit Neovim |
| `:qa!` | Quit everything, discard all changes |

**E37 / E162 "No write since last change"** → you have unsaved changes. Use `:wa` to save them, or `:qa!` to throw them away.

## Moving Around
| Key | Action |
|---|---|
| `h j k l` | Left / down / up / right |
| `5j` / `3k` | Move 5 down / 3 up (use the relative numbers) |
| `w` / `b` / `e` | Next word / previous word / end of word |
| `0` / `^` / `$` | Start of line / first character / end of line |
| `gg` / `G` | Top / bottom of file |
| `:42` | Go to line 42 |
| `<C-d>` / `<C-u>` | Half page down / up |
| `%` | Jump to matching bracket |
| `<C-o>` / `<C-i>` | Jump back / forward (after gd, searches, etc.) |

## Editing
| Key | Action |
|---|---|
| `x` | Delete character |
| `dd` / `yy` / `cc` | Delete / copy (yank) / change the whole line |
| `dw` / `cw` | Delete / change a word |
| `ciw` | Change the word under the cursor |
| `ci"` / `ci(` | Change inside quotes / brackets |
| `p` / `P` | Paste after / before (uses Mac clipboard) |
| `u` / `<C-r>` | Undo / redo |
| `.` | Repeat last change |
| `>>` / `<<` | Indent / unindent line (`>` / `<` in Visual mode) |
| `gg=G` | Re-indent the whole file |

## Deleting More Than a Word
| Key | Action |
|---|---|
| `v` → move → `d` | Delete from here to there (see it first) |
| `V` → move → `d` | Same, whole lines |
| `D` | Delete to end of line |
| `d0` | Delete to start of line |
| `dt,` | Delete up **t**o the next `,` (any character) |
| `df,` | Same, including the `,` |
| `d/foo` + Enter | Delete up to the next "foo" |
| `d3w` / `d2b` | Delete 3 words forward / 2 back |
| `.` | Repeat last edit (`dw` then `...`) |
| `c` instead of `d` | Same, then start typing (e.g. `ct)`) |
| `<C-w>` / `<C-u>` | Insert mode: delete word / to line start |

## Search
| Key | Action |
|---|---|
| `/text` | Search forward (`?text` backward) |
| `n` / `N` | Next / previous match |
| `*` | Search for word under cursor |
| `:%s/old/new/g` | Replace all in file (add `c` to confirm each) |

## Files & Buffers
| Key | Action |
|---|---|
| `<leader>e` | Toggle Neo-tree file tree |
| `<leader>cd` | Open built-in file browser (netrw) |
| `:e path` | Open a file |
| `:bn` / `:bp` | Next / previous open file |
| `:bd` | Close current file (buffer) |

## Telescope
| Key | Action |
|---|---|
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep (search text in project) |
| `<leader>fb` | Open buffers |
| `<leader>fh` | Help tags |
| `<C-n>` / `<C-p>` | Next / previous result |
| `<C-x>` / `<C-v>` | Open in horizontal / vertical split |
| `Esc` | Close |

Search syntax: `'exact`  `^start`  `end$`  `!exclude`  `a | b`

## Neo-tree (inside the tree)
| Key | Action |
|---|---|
| `Enter` | Open file / expand folder |
| `Backspace` | Go up to parent folder |
| `.` | Make folder the root |
| `a` | Add file (end with `/` for folder) |
| `d` / `r` / `m` | Delete / rename / move |
| `H` | Toggle hidden files |
| `?` | Show all keys |

## Windows (Splits)
| Key | Action |
|---|---|
| `:vsplit` / `:split` | Split right / below |
| `<C-w>h/j/k/l` | Move to left / down / up / right window |
| `<C-w>q` | Close window |
| `<C-w>=` | Make windows equal size |

## LSP (code intelligence)
| Key | Action |
|---|---|
| `K` | Hover docs |
| `gd` / `gD` | Go to definition / declaration |
| `grr` | Find references |
| `gri` | Go to implementation |
| `grn` | Rename symbol |
| `gra` | Code actions (quick fixes) |
| `gO` | List symbols in file |
| `<C-s>` | Signature help (Insert mode) |
| `<leader>lf` | Format file |

## Completion (Insert mode)
| Key | Action |
|---|---|
| `<C-n>` / `<C-p>` | Next / previous suggestion (or `Up` / `Down`) |
| `<C-y>` | Accept suggestion |
| `<C-e>` | Close the menu |
| `<C-space>` | Open the menu / show docs |
| `<C-b>` / `<C-f>` | Scroll the docs popup |
| `Tab` / `<S-Tab>` | Jump to next / previous snippet field |
| `<C-k>` | Toggle function signature help |

Brackets and quotes close automatically: type `(` and you get `()`.

## Git (in a git repo)
| Key | Action |
|---|---|
| `]h` / `[h` | Next / previous changed block (hunk) |
| `<leader>hp` | Preview the change |
| `<leader>hs` | Stage the change |
| `<leader>hr` | Undo the change (reset to last commit) |
| `<leader>hb` | Who last changed this line (blame) |

Margin marks: **green** = added, **blue** = changed, **red** = deleted.

## Diagnostics (errors & warnings)
| Key | Action |
|---|---|
| `]d` / `[d` | Next / previous diagnostic |
| `<C-w>d` | Show full message in a popup |

## Handy Commands
| Command | Action |
|---|---|
| `:Lazy` | Plugin manager (install / update plugins) |
| `:Mason` | Language server installer |
| `:checkhealth` | Diagnose problems (`:checkhealth vim.lsp`) |
| `:InspectTree` | Show Treesitter syntax tree |
| `:noh` | Clear search highlight |
| `:help topic` | Built-in help |
