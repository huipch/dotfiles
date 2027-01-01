# Run before vendor_conf.d/mise-activate.fish so Homebrew precedes /usr/bin
# without overriding mise tools or explicit inherited tool paths.
set -l _brew_prefix
if set -q HOMEBREW_PREFIX; and test -n "$HOMEBREW_PREFIX"
    set _brew_prefix "$HOMEBREW_PREFIX"
else if test -x /opt/homebrew/bin/brew
    set _brew_prefix /opt/homebrew
else if test -x /usr/local/bin/brew
    set _brew_prefix /usr/local
end

set -l _preferred_paths
if status is-login
    # macOS path_helper runs before conf.d; only restore explicit inherited tool
    # directories (never relative entries like '.' or arbitrary fallback dirs).
    set -l _mise_data_dir "$HOME/.local/share/mise"
    if set -q MISE_DATA_DIR; and test -n "$MISE_DATA_DIR"
        set _mise_data_dir "$MISE_DATA_DIR"
    else if set -q XDG_DATA_HOME; and test -n "$XDG_DATA_HOME"
        set _mise_data_dir "$XDG_DATA_HOME/mise"
    end

    for _dir in $PATH
        if not string match -qr '^/' -- "$_dir"; or string match -qr '(^|/)\.\.?(/|$)' -- "$_dir"; or not test -d "$_dir"
            continue
        end
        if set -q VIRTUAL_ENV; and string match -qr '^/' -- "$VIRTUAL_ENV"; and test "$_dir" = "$VIRTUAL_ENV/bin"
            set -a _preferred_paths "$_dir"
        else if test -n "$_brew_prefix"; and string match -q -- "$_brew_prefix/opt/*/bin" "$_dir"
            set -a _preferred_paths "$_dir"
        else if string match -q -- "$_mise_data_dir/installs/*" "$_dir"
            set -a _preferred_paths "$_dir"
        end
    end
else
    for _dir in $PATH
        if test "$_dir" = /usr/bin -o "$_dir" = /bin
            break
        end
        if test -n "$_brew_prefix"; and test "$_dir" = "$_brew_prefix/bin" -o "$_dir" = "$_brew_prefix/sbin"
            break
        end
        if string match -qr '^/' -- "$_dir"; and not string match -qr '(^|/)\.\.?(/|$)' -- "$_dir"; and test -d "$_dir"
            set -a _preferred_paths "$_dir"
        end
    end
end

if not set -q HOMEBREW_PREFIX; or test -z "$HOMEBREW_PREFIX"
    if test -n "$_brew_prefix"; and test -x "$_brew_prefix/bin/brew"
        "$_brew_prefix/bin/brew" shellenv fish | source
    end
else
    fish_add_path --global --move --path "$HOMEBREW_PREFIX/bin" "$HOMEBREW_PREFIX/sbin"
end

if set -q _preferred_paths[1]
    fish_add_path --global --move --path $_preferred_paths
end

alias cage '/Applications/Cage.app/Contents/Resources/cage'
