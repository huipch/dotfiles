# Run before vendor_conf.d/mise-activate.fish so Homebrew precedes /usr/bin
# without overriding mise tools or inherited tool paths.
set -l _preferred_paths
if status is-login
    # Fish on macOS runs path_helper before conf.d, pushing inherited non-system
    # tool paths after /etc/paths and /etc/paths.d/*.
    set -l _system_paths
    for _file in (path filter -f /etc/paths /etc/paths.d/*)
        for _line in (string trim <"$_file" | string match -rv '^$')
            set -a _system_paths "$_line"
        end
    end
    for _dir in $PATH
        if not contains -- "$_dir" $_system_paths
            set -a _preferred_paths "$_dir"
        end
    end
else
    for _dir in $PATH
        if test "$_dir" = /usr/bin -o "$_dir" = /bin
            break
        end
        set -a _preferred_paths "$_dir"
    end
end

if not set -q HOMEBREW_PREFIX
    for _brew_bin in /opt/homebrew/bin/brew /usr/local/bin/brew
        if test -x "$_brew_bin"
            "$_brew_bin" shellenv fish | source
            break
        end
    end
else
    fish_add_path --global --move --path "$HOMEBREW_PREFIX/bin" "$HOMEBREW_PREFIX/sbin"
end

if set -q _preferred_paths[1]
    fish_add_path --global --move --path $_preferred_paths
end

alias cage '/Applications/Cage.app/Contents/Resources/cage'
