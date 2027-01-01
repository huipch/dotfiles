setopt HIST_IGNORE_SPACE

brew_prefix=${HOMEBREW_PREFIX:-/opt/homebrew}
# Editors can start interactive shells without reading .zprofile.
if [[ ! -o login && -x "$brew_prefix/bin/brew" ]]; then
  path=("$brew_prefix/bin" "$brew_prefix/sbin" $path)
  if (( ${+_preferred_path} && ${#_preferred_path} )); then
    path=("${_preferred_path[@]}" $path)
  fi
fi
unset _preferred_path

if (( $+commands[mise] )); then
  eval "$(mise activate zsh)"
fi

# Completions
# Keep plugin fpath entries under opt to avoid the group-writable Homebrew share directory.
typeset -U fpath
fpath=("$brew_prefix/share/zsh/site-functions" "$brew_prefix/opt/zsh-completions/share/zsh-completions" $fpath)

autoload -Uz compinit
() {
  local -a fresh=("${ZDOTDIR:-$HOME}/.zcompdump"(Nmh-24))
  if (( $#fresh )); then
    compinit -C
  else
    compinit
  fi
}

_load_uv_completion() {
  if ! (( $+commands[uv] )); then
    _default "$@"
    return
  fi
  local script
  script="$(uv generate-shell-completion zsh 2>/dev/null)" || { _default "$@"; return; }
  [[ -n "$script" ]] && eval "$script" && (( $+functions[_uv] )) || { _default "$@"; return; }
  unfunction _load_uv_completion 2>/dev/null
  _uv "$@"
}
compdef _load_uv_completion uv

_load_uvx_completion() {
  if ! (( $+commands[uvx] )); then
    _default "$@"
    return
  fi
  local script
  script="$(uvx --generate-shell-completion zsh 2>/dev/null)" || { _default "$@"; return; }
  [[ -n "$script" ]] && eval "$script" && (( $+functions[_uvx] )) || { _default "$@"; return; }
  unfunction _load_uvx_completion 2>/dev/null
  _uvx "$@"
}
compdef _load_uvx_completion uvx

# Files
alias la='ls -lAh'
alias ll='eza -lAg --git --group-directories-first'
alias tree='eza -Ta --icons --ignore-glob="node_modules|.git|.vscode|.DS_Store"'
alias lt='eza -aT --color=always --group-directories-first' # tree listing
alias l.='eza -a | egrep "^\."'

# git
alias ga='git add'
alias gaa='git add --all'
alias gcmsg='git commit -m'
alias gst='git status'
alias gp='git push'

alias grep='grep --color=auto'

alias zshenv='nvim ~/dotfiles/zsh/.zshenv'
alias zshrc='nvim ~/dotfiles/zsh/.zshrc'

alias vim='nvim'

alias src='exec zsh'
alias batd='bat --diff'

# Plugins
# Initialize Vi keymaps before fzf-tab and Atuin bind their keys.
bindkey -v
KEYTIMEOUT=10
# Keep common editing keys in Vi insert mode; .end-of-line avoids accepting autosuggestions.
bindkey -M viins '^A' beginning-of-line
bindkey -M viins '^E' .end-of-line
bindkey -M viins '^B' backward-char
bindkey -M viins '^F' forward-char
bindkey -M viins '^K' kill-line
bindkey -M viins '^N' down-line-or-history
bindkey -M viins '^P' up-line-or-history
bindkey -M viins '^T' transpose-chars
bindkey -M viins '^Y' yank
bindkey -M viins '^_' undo

zstyle ':completion:*:git-checkout:*' sort false
zstyle ':completion:*:descriptions' format '[%d]'
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':fzf-tab:*' fzf-command ftb-tmux-popup
zstyle ':fzf-tab:*' show-group brief
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza -1 --color=always -- "$realpath"'

# Load fzf-tab before plugins that wrap ZLE widgets.
if [[ -r "$brew_prefix/share/fzf-tab/fzf-tab.zsh" ]]; then
  source "$brew_prefix/share/fzf-tab/fzf-tab.zsh"
fi

if [[ "$TERM" != "dumb" ]] && (( $+commands[starship] )); then
  eval "$(starship init zsh)"
  RPROMPT=''  # Skip Starship's empty right prompt.
fi

# Keep Starship's keymap hook and restore the terminal cursor outside ZLE.
if [[ "$TERM" != "dumb" ]]; then
  autoload -Uz add-zle-hook-widget
  _vi_cursor() {
    case $KEYMAP in
      vicmd|visual|viopp) printf '\e[2 q' ;;
      *)                  printf '\e[6 q' ;;
    esac
  }
  _reset_vi_cursor() { printf '\e[0 q' }
  add-zle-hook-widget line-init _vi_cursor
  add-zle-hook-widget keymap-select _vi_cursor
  add-zle-hook-widget line-finish _reset_vi_cursor
fi

if (( $+commands[zoxide] )); then
  eval "$(zoxide init zsh)"
fi

if (( $+commands[atuin] )); then
  eval "$(atuin init zsh --disable-up-arrow)"
fi

if [[ -r "$brew_prefix/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ]]; then
  source "$brew_prefix/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
fi
highlight_plugin="$brew_prefix/opt/zsh-fast-syntax-highlighting/share/zsh-fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh"
[[ -r "$highlight_plugin" ]] && source "$highlight_plugin"
unset highlight_plugin brew_prefix
