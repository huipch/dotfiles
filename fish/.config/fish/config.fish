if not set -q HOMEBREW_PREFIX
    for brew_bin in /opt/homebrew/bin/brew /usr/local/bin/brew
        if test -x $brew_bin
            $brew_bin shellenv | source
            break
        end
    end
else if status is-login; or not contains -- "$HOMEBREW_PREFIX/bin" $PATH
    fish_add_path --global --move --path "$HOMEBREW_PREFIX/bin" "$HOMEBREW_PREFIX/sbin"
end

if status is-interactive
    starship init fish --print-full-init | source
    zoxide init fish | source
    if functions -q fzf_configure_bindings
        fzf_configure_bindings --history=
    end
    if type -q atuin
        atuin init fish --disable-up-arrow | source
    end
end

function fish_greeting
end

function fish_user_key_bindings
    # Execute this once per mode that emacs bindings should be used in
    fish_default_key_bindings -M insert

    # Then execute the vi-bindings so they take precedence when there's a conflict.
    # Without --no-erase fish_vi_key_bindings will default to
    # resetting all bindings.
    # The argument specifies the initial mode (insert, "default" or visual).
    fish_vi_key_bindings --no-erase insert
end

if not set -q fish_vim_mode; or test "$fish_vim_mode" = "enable"
    # Emulates vim's cursor shape behavior
    # Set the normal and visual mode cursors to a block
    set fish_cursor_default block
    # Set the insert mode cursor to a line
    set fish_cursor_insert line
    # Set the replace mode cursors to an underscore
    set fish_cursor_replace_one underscore
    set fish_cursor_replace underscore
    # Set the external cursor to a line. The external cursor appears when a command is started.
    # The cursor shape takes the value of fish_cursor_default when fish_cursor_external is not specified.
    set fish_cursor_external line
    # The following variable can be used to configure cursor shape in
    # visual mode, but due to fish_cursor_default, is redundant here
    set fish_cursor_visual block
end

# fish_history controls the history session name, not the history size.
# Leave it unset to use the default fish_history file.

# In kitty with DoomOne, autosuggestions are too faint, so darken them a bit.
# set -g fish_color_autosuggestion "888"

# Custom scripts from bin/
fish_add_path --global --move --path $HOME/.local/bin
