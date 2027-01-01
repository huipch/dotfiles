# macOS path_helper can put /usr/bin before an inherited Homebrew PATH.
if [[ -n "$HOMEBREW_PREFIX" ]]; then
  path=("$HOMEBREW_PREFIX/bin" "$HOMEBREW_PREFIX/sbin" $path)
elif [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv zsh)"
fi

if (( ${+_preferred_path} && ${#_preferred_path} )); then
  path=("${_preferred_path[@]}" $path)
fi
unset _preferred_path
