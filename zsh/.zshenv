# XDG
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"

# Editor
export EDITOR="nvim"
export VISUAL="nvim"

# Keep inherited tool paths ahead of system bins when Homebrew or path_helper runs.
if [[ -o login || -o interactive ]]; then
  _preferred_path=()
  _system_index=${path[(i)(/usr/bin|/bin)]}
  if (( _system_index > 1 )); then
    _preferred_path=("${(@)path[1,_system_index-1]}")
  fi
  unset _system_index
fi

typeset -U path PATH
path=(/usr/local/sbin "$HOME/scripts" "$HOME/.local/bin" $path)
