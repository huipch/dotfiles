# Dotfiles

Personal config for Linux and macOS, on personal and work machines. Deployed as
symlinks with [mise](https://mise.jdx.dev/dotfiles.html).

## Layout

Each app has its own directory, and paths inside it match `$HOME`. The `mise`
files say which machines get which directories:

| File | Used on |
|---|---|
| `mise.toml` | Every machine, with the personal `.gitconfig` |
| `mise.linux.toml`, `mise.macos.toml` | That system only, detected automatically |
| `mise.local.toml` | This machine only, not in git. A group with the same name replaces the one above, a new name adds to it |

## New machine

1. Clone the repository:

   ```sh
   git clone https://github.com/huipengcheng/dotfiles.git ~/dotfiles
   cd ~/dotfiles
   ```

2. Install mise 2026.12 or newer. On macOS, the [Brewfile](#macos-packages)
   includes mise. Put machine-specific overrides such as a different
   `.gitconfig` in `mise.local.toml`.

3. Preview, then link everything:

   ```sh
   mise trust --all
   mise dot apply --dry-run
   mise dot apply
   ```

   mise does not overwrite existing files. If it lists any, move them away and run it
   again.

4. Linux with keyd only. Copy the keyd config to `/etc/keyd` and restart keyd. This
   replaces everything in `/etc/keyd`, and asks for `sudo` only if something changed:

   ```sh
   mise bootstrap
   ```

Copy Firefox's `chrome/` into the right profile directory by hand.

## macOS packages

Both Macs use the same [Brewfile](Brewfile). From `~/dotfiles`, run
`brew bundle list --all` to preview the selection and
`brew bundle install --no-upgrade` to install missing packages.
Sign in to the Mac App Store for Be Focused.

To use the same file from any directory, set `HOMEBREW_BUNDLE_FILE_GLOBAL`
in `~/.homebrew/brew.env` (or `$XDG_CONFIG_HOME/homebrew/brew.env` if set).
Use the absolute path. From the repository root, print the line to add with:

```sh
echo "HOMEBREW_BUNDLE_FILE_GLOBAL=$PWD/Brewfile"
```

- Edit the package list with `brew bundle edit --global`.
- Run `brew bundle install --global --no-upgrade` to install missing packages.
- Review and commit the Brewfile change. On the other Mac, pull and run the
  same install command. Removing a line leaves the installed package in place.

## Daily use

Run these inside `~/dotfiles`:

- Edit a file: nothing to run, it is a symlink.
- Add a file: `git add` it, then `mise dot apply`
- Delete a file, or pull changes: `mise dot apply --prune`
- Change keyd config: `mise bootstrap`
- Check the state: `mise dot status`

To add an app, create its directory and add one line to the right `mise` file.

## License

See [LICENSE](LICENSE).
