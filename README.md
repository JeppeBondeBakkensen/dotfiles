# dotfiles

Personal macOS setup for JeppeBondeBakkensen.

## What this manages

- Homebrew packages, apps, and fonts through `Brewfile`
- Git identity and defaults
- zsh with Starship
- Ghostty terminal config
- VS Code settings and extension list
- macOS defaults
- Neovim placeholder, to be configured later

## Install

Install everything:

```sh
cd ~/dotfiles
./install.sh
```

Install one group at a time:

```sh
./install.sh core
./install.sh dev
./install.sh apps
./install.sh fonts
./install.sh latex
```

Other useful targets:

```sh
./install.sh links
./install.sh macos
./install.sh vscode
```

Run Homebrew bundle separately if you only want packages:

```sh
brew bundle --file ~/dotfiles/brew/Brewfile.core
```

After installing VS Code extensions, refresh the tracked list with:

```sh
code --list-extensions > ~/dotfiles/vscode/extensions.txt
```
