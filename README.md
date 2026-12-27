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

1. Install mise 2026.12 or newer, then clone:

   ```sh
   git clone https://github.com/huipengcheng/dotfiles.git ~/dotfiles
   cd ~/dotfiles
   ```

2. Optional. If this machine needs something different, for example another
   `.gitconfig`, put it in `mise.local.toml`.

3. Linux only. Fetch the zathura theme:

   ```sh
   git submodule update --init
   ```

4. Preview, then link everything:

   ```sh
   mise trust --all
   mise dot apply --dry-run
   mise dot apply
   ```

   mise does not overwrite existing files. If it lists any, move them away and run it
   again.

5. Linux with keyd only. Copy the keyd config to `/etc/keyd` and restart keyd. This
   replaces everything in `/etc/keyd`, and asks for `sudo` only if something changed:

   ```sh
   mise bootstrap
   ```

Installing the apps themselves is not covered. Copy Firefox's `chrome/` into the
right profile directory by hand.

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
