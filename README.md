# dotfiles

My macOS setup: **AeroSpace** (tiling window manager), **Alacritty** (terminal) and **Zellij** (multiplexer), all in Gruvbox Dark with JetBrainsMono Nerd Font.

## Install

```bash
git clone https://github.com/n1rna/dotfiles ~/dotfiles
cd ~/dotfiles
./install.sh
```

This installs the apps and font from the `Brewfile`, then symlinks every config into `$HOME`. If a file is already there, it is moved to `<file>.bak.<timestamp>` first. Because the configs are symlinks, edits on either machine land in the repo; commit and pull to sync.

After the first install, open AeroSpace and grant it Accessibility permission.

Other options:

```bash
./install.sh zellij alacritty   # link only some packages (skips Homebrew)
NO_BREW=1 ./install.sh          # link everything, skip Homebrew
```

## Layout

Each top-level directory is a package whose contents mirror `$HOME`, so it also works with [GNU Stow](https://www.gnu.org/software/stow/) (`stow aerospace alacritty zellij`).

| Package     | Installs to                          |
| ----------- | ------------------------------------ |
| `aerospace` | `~/.aerospace.toml`                  |
| `alacritty` | `~/.config/alacritty/alacritty.toml` |
| `zellij`    | `~/.config/zellij/config.kdl`        |

Alacritty launches straight into a Zellij session (`zellij attach -c default`), so Zellij has to be installed.

## Adding a config

```bash
mkdir -p foo/.config/foo
mv ~/.config/foo/config foo/.config/foo/
./install.sh foo
```
