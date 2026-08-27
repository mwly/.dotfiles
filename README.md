# .dotfiles

These are my dotfiles, managed with GNU Stow. Used on Manjaro and Debian/Ubuntu.

@mwly 

use stow <Dir> to install the path one path above
eg.   ~/dotfiles/nvim/.config/...  ->  ~/.config/...


# Shell
`profile/` contains `.bashrc`, `.zshrc` and `.profile`. Both shells use the
[starship](https://starship.rs) prompt (`starship/`), no oh-my-zsh needed.

install starship

Optional for zsh: `zsh-autosuggestions`, `zsh-syntax-highlighting`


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



## GNOME REMAPs not done in this config yet but i am so used to it:
Super + h: focus on next window to left
Super + l: focus on next window to right
Super + j: move to next lower workspace
Super + k: move to next upper workspace


ToDo: 
* Catch all Runner logic
* expand dot folders for stows option "--dotfiles"
* Plugs to consider:
    * subsitute coc for tree-sitter
    * 
