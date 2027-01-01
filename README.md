# Dotfiles

Personal config for Linux and macOS, on personal and work machines. Deployed as
symlinks with [mise](https://mise.jdx.dev/dotfiles.html).

## Layout

Each app has its own directory, and paths inside it match `$HOME`. The `mise`
files say which machines get which directories:

| File | Used on |
|---|---|
| `mise.toml` | Every machine, including shared Git config in `~/.config/git/config` |
| `mise.linux.toml`, `mise.macos.toml` | That system only, detected automatically |
| `mise.local.toml` | This machine only, not in git. A group with the same name replaces the one above, a new name adds to it |

### Git

Git reads `~/.config/git/config` first and `~/.gitconfig` second. Shared
preferences live in `git/.config/git/config` (with `user.useConfigOnly = true`
and no identity), while per-machine identity, credential helpers, and overrides
live in `~/.gitconfig`.

On a work machine, keep the public `git` group and add a separate private
`git-work` group in `mise.local.toml` to manage `~/.gitconfig`.

## New machine

1. Clone the repository:

   ```sh
   git clone https://github.com/huipch/dotfiles.git ~/dotfiles
   cd ~/dotfiles
   ```

2. Install mise 2026.12 or newer. On macOS, the [Brewfile](#macos-packages)
   includes mise. Put machine-specific additions such as a separate private
   `git-work` group in `mise.local.toml`.

3. Preview, then link everything:

   ```sh
   mise trust --all
   mise dot apply --dry-run
   mise dot apply
   ```

   mise does not overwrite existing files. If it lists any, move them away and run it
   again.

   On macOS, `~/.zshenv`, `~/.zprofile`, and `~/.zshrc` stay regular files rather
   than symlinks: `mise dot apply` only prepends a `source` line to each file,
   leaving installer-managed lines intact. If any of those three is already a
   symlink, back it up, replace it with a regular file before applying, and
   remove any duplicate `source` lines so startup files are not loaded twice.

4. Provision `~/.gitconfig` before running `git config --global` (create it
   with your `[user]` section on a personal machine, or let the private
   `git-work` group in `mise.local.toml` link it on a work machine). Without
   `~/.gitconfig`, `git config --global` writes into the symlinked
   `~/.config/git/config`.

5. Linux with keyd only. Copy the keyd config to `/etc/keyd` and restart keyd. This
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

## Development tools

Language runtimes and SDKs (such as Go, Java, Node, Python, Maven, and uv) are
managed with mise rather than pinned globally in this repository or installed
via the Brewfile.

- Configure per-machine defaults in `~/.config/mise/config.toml` and install
  them with `mise install`.
- Project directories can override versions with their own mise config; Zsh and
  Fish activate mise automatically to switch versions as you move between
  projects.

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
