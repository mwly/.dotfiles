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
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

command -v eza >/dev/null && alias ls='eza --group-directories-first'
command -v eza >/dev/null && alias ll='eza -alF --group-directories-first'
command -v eza >/dev/null && alias la='eza -A --group-directories-first'
command -v eza >/dev/null && alias l='eza -F --group-directories-first'

cat() {
  if ! command -v bat >/dev/null; then
    command cat "$@"
    return
  fi

  if [ ! -t 0 ]; then
    command cat "$@"
    return
  fi

  for arg in "$@"; do
    case "$arg" in
      --)
        break
        ;;
      --number|--number-nonblank|--show-all|--show-ends|--show-nonprinting|--show-tabs|--squeeze-blank)
        command cat "$@"
        return
        ;;
      -*)
        short_flags="${arg#-}"
        case "$short_flags" in
          *[AbenstTuv]*)
            command cat "$@"
            return
            ;;
        esac
        ;;
    esac
  done

  command bat --paging=never --style=plain "$@"
}

export PATH=~/go/bin:$PATH
export PATH=~/.config/scripts:$PATH
export PATH=~/.local/bin:$PATH
export PATH=~/.opencode/bin:$PATH

command -v zoxide >/dev/null && eval "$(zoxide init zsh --cmd cd)"

eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"


# LASTLY start starship with zsh
command -v starship >/dev/null && eval "$(starship init zsh)"
