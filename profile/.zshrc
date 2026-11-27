# Use powerline
USE_POWERLINE="true"
# Source manjaro-zsh-configuration
if [[ -e /usr/share/zsh/manjaro-zsh-config ]]; then
  source /usr/share/zsh/manjaro-zsh-config
fi
# Use manjaro zsh prompt
if [[ -e /usr/share/zsh/manjaro-zsh-prompt ]]; then
  source /usr/share/zsh/manjaro-zsh-prompt
fi

export EDITOR=/usr/bin/nvim

# history
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=20000
setopt hist_ignore_dups hist_ignore_space append_history share_history

# aliases
alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias cp='cp -i'
alias df='df -h'
alias free='free -m'
alias more=less
# notify after long running commands: sleep 10; alert
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(fc -ln -1 | sed -e '\''s/[;&|]\s*alert$//'\'')"'
alias vpn2vlan='sudo openvpn --config ~/OpenVPN/config/kit-vpn2vlan/kit-vpn2vlan.ovpn'

[ -f ~/.bash_aliases ] && . ~/.bash_aliases

export PATH=~/go/bin:$PATH
export PATH=~/.config/scripts:$PATH
export PATH=~/.local/bin:$PATH
export PATH=~/.opencode/bin:$PATH
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"


# LASTLY start starship with zsh
command -v starship >/dev/null && eval "$(starship init zsh)"
