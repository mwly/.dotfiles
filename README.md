# .dotfiles

These are my dotfiles, managed with GNU Stow. Used on Manjaro and Debian/Ubuntu.

@mwly 

use stow <Dir> to install the path one path above
eg.   ~/dotfiles/nvim/.config/...  ->  ~/.config/...

| dir         | what                                                      |
|-------------|-----------------------------------------------------------|
| `nvim`      | neovim                                                    |
| `profile`   | `.bashrc`, `.zshrc`, `.profile`, `.inputrc`               |
| `starship`  | prompt                                                    |
| `alacritty` | terminal (Manjaro)                                        |
| `git`       | `.gitconfig`                                              |
| `glow`      | markdown viewer                                           |
| `opencode`  | opencode config (`npm install` in `~/.config/opencode` afterwards) |
| `claude`    | Claude Code settings + global skills (also read by opencode) |
| `gnome`     | dconf dumps, not stowed: `gnome/load.sh` (see below)     |
| `fonts`     | ComicMono Nerd Font (free). Comic Code (paid) is NOT here, copy it to `~/.local/share/fonts/` manually |

# Software manifest
Source of truth is `packages.yaml` (custom schema).

Platforms:
- Ubuntu (`apt`)
- Arch (`pacman`)

Required bootstrap tools:
- `cargo`
- `npm`

Required packages (human-readable mirror of `packages.yaml`):
- `git`
- `stow`
- `neovim`
- `zsh`
- `starship`
- `ripgrep`
- `fd` (`fd-find` on Ubuntu)
- `npm`
- `cargo` (`rust` package on Arch)
- `jj` (install via `cargo install --locked jj-cli`)
- `starship-jj` (install via `cargo install --locked starship-jj`)
- `tree-sitter` (`tree-sitter-cli` package)

Optional packages:
- `bat` (installed via `cargo install bat`; aliased as `cat` in shell rc)
- `eza` (installed via `cargo install eza`; aliased as `ls`/`ll`/`la`/`l` in shell rc)
- `zoxide` (installed via `cargo install zoxide`; initialized as `cd` in shell rc)
- `zathura`
- `glow` (manual on Ubuntu, package on Arch)
- `alacritty`
- `zsh-autosuggestions`
- `zsh-syntax-highlighting`
- `openvpn`
- `notify-send` (`libnotify-bin` on Ubuntu, `libnotify` on Arch)

Machine-specific packages:
- `dconf` (`dconf-cli` on Ubuntu)
- `gnome-extensions` CLI (from `gnome-shell` package)
- `ptyxis`
- `bash-completion`

Manual installs:
- required: `paperwm`, `comicmono-nerd-font`
- optional: `linuxbrew`

Install order:
1. Install required distro packages and bootstrap tools.
2. Stow dotfiles (`stow <dir>`).
3. Install cargo packages (`jj-cli`, `starship-jj`).
4. Run `npm install` in `~/.config/opencode`.
5. Apply desktop settings (`gnome/load.sh`) on GNOME machines.

Details (reasons, per-platform package names, source references) live in `packages.yaml`.

# Agent skills
Global skills live in `claude/.claude/skills/<name>/SKILL.md`. Both Claude Code
and opencode load `~/.claude/skills/`, so this is the single place for them.
Agents and MCP servers are tool-specific (`~/.claude/agents` vs
`~/.config/opencode/agents`, `settings.json` vs `opencode.jsonc`).

# GNOME (PaperWM, keybindings, Ptyxis)
Install first: PaperWM (extensions.gnome.org or `gext install paperwm@paperwm.github.com`),
Ptyxis, and the fonts. Then `gnome/load.sh`. If PaperWM keybindings do not
take effect: `gnome-extensions disable paperwm@paperwm.github.com && gnome-extensions enable paperwm@paperwm.github.com`.

Lives in dconf, not in files. `gnome/dump.sh` writes the current settings to
`gnome/*.dconf`, `gnome/load.sh` restores them. Disable/enable PaperWM after
loading. Workspace names/uuids and PaperWM's restore-state are excluded.


# Shell
`profile/` contains `.bashrc`, `.zshrc` and `.profile`. Both shells use the
[starship](https://starship.rs) prompt (`starship/`), no oh-my-zsh needed.

Install [starship](https://starship.rs) (>= 1.23, the config uses the `cpp`
module; Debian's package is older, use the install script or `cargo install starship`).
The prompt also needs `jj` and `starship-jj` for the jj module:
`cargo install --locked jj-cli starship-jj`

Optional for zsh: `zsh-autosuggestions`, `zsh-syntax-highlighting`

Drop-in CLI upgrades configured in shell rc files:
- `cat` -> wrapper function that uses `bat --paging=never --style=plain` interactively and falls back to `cat` for pipes/stdin and classic `cat` flags (`-n`, `-A`, etc.)
- `ls`/`ll`/`la`/`l` -> `eza ... --group-directories-first`
- `cd` -> `zoxide` (`zoxide init <shell> --cmd cd`)


# nvim install prequisites
install vim-plug
install npm for coc
install tree-sitter
install ripgrep


## vim mappings
* <C-vimkeys>: select window in direction
* Tab/S-Tab: navigate dropdown
* J/K: in visualmode Zeile verschieben
* F5: Open/Close Undotree 
* F9: invoke makefile
* leader +
    * h/l: select next tab
    * n: open nerdtree
    * y: yank to clipboard
    * x: make current file chmod +x
    * /: find replace all instances of hovered word in buffer
    * tr: open terminal on the right
    * tu: open terminal underneath
    * a: autoformat
    * ff: fuzzyfind all git-tracked files
    * fg: fuzzyfind grep current buffer
    * fh: fuzzyfind all help_tags
    * ww: add file to harpoon
    * we: open harpoon menu
    * 1/2/3/4: harpoon file x
    * gg: git
    * m: everything vimtex
    * ml: tex-compile
    * mv: texpreview
    * c: coc-codeaction
    * pr: run python code
    * gr: run go code
    * gd: open go-doc
    * gs: go to go-def
    * gt: go to type definition
    * gi: go to implementation
    * rr: rust-run



## GNOME / PaperWM bindings (see gnome/paperwm.dconf)
* Super + h/l: focus window left/right
* Super + j/k: workspace down/up
* Super + Shift + h/j/k/l: switch monitor
* Super + Ctrl + Shift + h/j/k/l: move window to monitor
* Super + w: take window
* Super + q: close window
* Super + t: terminal


ToDo: 
* Catch all Runner logic
* expand dot folders for stows option "--dotfiles"
* Plugs to consider:
    * subsitute coc for tree-sitter
    * 
