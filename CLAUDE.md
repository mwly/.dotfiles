# CLAUDE.md

This file provides context for AI agents working with this dotfiles repository.

## Repository Overview

Personal dotfiles for @mwly, managed with [GNU Stow](https://www.gnu.org/software/stow/). Used on Manjaro and Debian/Ubuntu machines.

## Structure

```
.dotfiles/
├── nvim/           # Neovim configuration
├── profile/        # Shell configuration (.bashrc, .zshrc, .profile, .inputrc)
├── alacritty/      # Alacritty terminal emulator (Manjaro machine)
├── starship/       # Starship prompt
├── git/            # .gitconfig
├── glow/           # glow markdown viewer
├── opencode/       # opencode config (opencode.jsonc, package.json)
├── claude/         # Claude Code settings.json
├── gnome/          # dconf dumps (PaperWM, keybindings, Ptyxis) + load.sh/dump.sh — NOT stowed
└── fonts/          # Custom fonts (ComicMono Nerd Font)
```

## Stow Convention

Each directory mirrors the home directory structure. Install with:
```bash
stow <directory>
```

Example: `nvim/.config/nvim/` symlinks to `~/.config/nvim/`

## Configuration Details

### Neovim (`nvim/.config/nvim/`)

- **Plugin manager**: vim-plug (plugins in `plugged/`)
- **Plugin configs**: `after/plugin/*.lua`
- **Main config**: `init.vim` (vimscript, not Lua)
- **Colorscheme**: Gruvbox (default)
- **LSP**: CoC.nvim
- **Leader key**: Space

Key plugins: Telescope, Harpoon, Fugitive, vim-go, vimtex, Treesitter, Lualine

### Shell (`profile/`)

- `.bashrc`: Manjaro-style base, plus history settings, `ll`/`la`/`l`/`alert`/`vpn2vlan` aliases, sources `~/.bash_aliases` if present
- `.zshrc`: sources Manjaro zsh config if present (no oh-my-zsh)
- `.profile`: login shell, sources `.bashrc` under bash, sets up PATH
- Prompt: Starship in both shells
- Editor: nvim
- PATH additions: `~/go/bin`, `~/.config/scripts`, `~/.local/bin`, `~/.opencode/bin`, cargo (`~/.cargo/env`, only if present)

### Alacritty (`alacritty/.config/alacritty/`)

- Config format: TOML (`alacritty.toml`)
- Font: ComicMono Nerd Font, 12pt
- Opacity: 50% with blur

### Agent configs (`claude/`, `opencode/`)

- Global skills live in a separate repo: `git@github.com:Moritz-Dorn/agentic-skills.git`, cloned to `~/.skills` and stowed with `cd ~/.skills && stow claude` → `~/.claude/skills`. Add new global skills there (`claude/.claude/skills/<name>/SKILL.md`), not here and not in `~/.config/opencode/skills/`. Read by both Claude Code and opencode.
- Agents and MCP servers are per tool: `~/.claude/agents` / `settings.json` vs `~/.config/opencode/agents` / `opencode.jsonc`.
- `opencode/`: `node_modules/` and lockfiles are gitignored; run `npm install` in `~/.config/opencode` after stowing.

### GNOME (`gnome/`)

- Not a stow package. `dump.sh` exports dconf paths to `*.dconf`, `load.sh` imports them.
- `paperwm.dconf` excludes `[workspaces*]` (uuids) and `restore-*` keys (PaperWM save-state). Keep it that way.
- Desktop: GNOME + PaperWM, terminal Ptyxis (Debian machine); Alacritty on Manjaro.

### Starship (`starship/.config/starship.toml`)

- Theme: Gruvbox colors
- Shows: OS, directory, git, jj (Jujutsu), language versions, time

## Languages & Tools

Primary: Go, Rust, Python, JavaScript/TypeScript, C, LaTeX

The owner uses:
- Git and Jujutsu (jj) for version control
- Makefiles for builds
- VimWiki for notes (`~/vimwiki/`)

## Conventions

- Indentation: 4 spaces
- Spell checking: German (de) for Markdown
- Keybindings: Vim-style, keyboard-driven workflow

## When Making Changes

1. Respect existing style and structure
2. Neovim plugins go in `init.vim` (Plug declarations), configs in `after/plugin/`
3. Use vimscript for `init.vim`, Lua for plugin configs
4. Test with `stow -n <dir>` (dry run) before applying
5. Keep configurations minimal and purposeful
