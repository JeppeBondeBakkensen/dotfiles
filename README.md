# dotfiles

Setup for my Mac.

## On a new Mac

Install [Homebrew](https://brew.sh), and then:

```bash
git clone https://github.com/JeppeBondeBakkensen/dotfiles.git ~/dotfiles
brew bundle --file ~/dotfiles/Brewfile
mkdir -p ~/.config
ln -s ~/dotfiles/nvim ~/.config/nvim
ln -s ~/dotfiles/ghostty ~/.config/ghostty
```

Neovim fetches its plugins the first time it is opened, in the versions in `nvim/nvim-pack-lock.json`.
The links fail if `~/.config/nvim` or `~/.config/ghostty` is there already: move the old one away first.

For Rust, install [rustup](https://rustup.rs). The document preview in Neovim also needs
`cargo install --git https://github.com/elijah-potter/tatum --locked`.
