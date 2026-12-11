# Shortcuts

## tmux

Prefix: `Ctrl-G` (press, release, then the key). `Ctrl-G` twice sends a literal `Ctrl-G`.

| Keys | Action |
| --- | --- |
| `Prefix v` | Split side by side |
| `Prefix s` / `Prefix -` | Split stacked |
| `Prefix h` `j` `k` `l` | Move to pane left / down / up / right |
| `Prefix H` `J` `K` `L` | Resize pane by 1 (repeatable) |
| `Prefix W` | Set pane width to 90 columns |
| `Prefix z` | Zoom / unzoom pane |
| `Prefix x` | Close pane |
| `Prefix c` | New window |
| `Prefix n` / `Prefix p` | Next / previous window |
| `Prefix 1`-`9` | Go to window |
| `Prefix X` | Toggle synchronized panes |
| `Prefix q` | Copy mode (vi keys) |
| `Prefix d` | Detach |
| `Prefix w` | Session / window tree |
| `Prefix R` | Reload config |

Copy mode: `v` start selection, `y` copy to the system clipboard.

### Sessions

From the shell:

| Command | Action |
| --- | --- |
| `tmux new -s work` | New session named `work` |
| `tmux new -A -s work` | Attach to `work`, or create it |
| `tmux attach -t work` | Attach to `work` |
| `tmux attach` | Attach to the most recent session |
| `tmux ls` | List sessions |
| `tmux rename-session -t work dev` | Rename a session |
| `tmux kill-session -t work` | Kill a session |
| `tmux kill-session -a` | Kill all sessions except the current one |
| `tmux kill-server` | Kill all sessions |

Inside tmux:

| Keys | Action |
| --- | --- |
| `Prefix d` | Detach (session keeps running) |
| `Prefix w` | Session / window tree (`x` kills the highlighted one) |
| `Prefix (` / `Prefix )` | Previous / next session |
| `Prefix $` | Rename session |
| `Prefix :` | Command prompt, e.g. `new -s work` |

## Neovim

Leader: `Space`.

### Files and search

| Keys | Action |
| --- | --- |
| `Space f f` | Find files |
| `Space f g` | Live grep |
| `Space f b` / `Space Space` | Buffers |
| `Space f a` | Find all files (hidden and ignored too) |
| `-` | Open parent directory (oil) |
| `Space ?` | Buffer-local keymaps (which-key) |

### Editing and navigation

| Keys | Action |
| --- | --- |
| `Ctrl-S` | Save all buffers |
| `Space w` / `Space q` | Write / quit |
| `Space x` | Delete buffer |
| `Shift-L` / `Shift-H` | Next / previous buffer |
| `Ctrl-h` `j` `k` `l` | Move between windows |
| `Ctrl-d` / `Ctrl-u` | Half page down / up, centered |
| `n` / `N` | Next / previous match, centered |
| `Esc` | Clear search highlight |
| `c*` | Change all occurrences of the word under the cursor |
| `J` (normal) | Join lines, cursor stays |
| `J` / `K` (visual) | Move selected lines down / up |
| `Space y` / `Space Y` | Yank to system clipboard |
| `Space y a` | Yank whole file to system clipboard |
| `Space p` (visual) | Paste without overwriting the register |
| `Space m` | Run `make` |
| `Space l g` | Lazygit |

### LSP

| Keys | Action |
| --- | --- |
| `K` | Hover |
| `g d` | Go to definition |
| `g r` | References |
| `Space r n` | Rename |
| `Space c a` | Code action |

### Completion

| Keys | Action |
| --- | --- |
| `Ctrl-Space` | Trigger completion |
| `Tab` | Next item / expand or jump snippet |
| `Enter` | Confirm |
| `Ctrl-e` | Abort |
| `Ctrl-b` / `Ctrl-f` | Scroll docs up / down |
| `Shift-Tab` | Accept Copilot suggestion |
