export EDITOR="nvim"
export VISUAL="nvim"
export DOTFILES="$HOME/dotfiles"

if [ -d "/opt/homebrew/bin" ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [ -d "/usr/local/bin" ]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

if command -v brew >/dev/null 2>&1; then
  export HOMEBREW_PREFIX="$(brew --prefix)"
  export DOTNET_ROOT="$HOMEBREW_PREFIX/opt/dotnet/libexec"
  export PATH="$HOMEBREW_PREFIX/opt/rustup/bin:$PATH"
  export PATH="$DOTNET_ROOT:$PATH"
fi

export PATH="$HOME/.cargo/bin:$PATH"

if command -v eza >/dev/null 2>&1; then
  alias ll="eza -lah --git"
  alias la="eza -la"
  alias ls="eza"
else
  alias ll="ls -lah"
  alias la="ls -la"
fi

if command -v bat >/dev/null 2>&1; then
  alias cat="bat"
fi

alias gs="git status"
alias lg="lazygit"
alias pdf="sioyek"

if command -v fzf >/dev/null 2>&1; then
  source <(fzf --zsh)
fi

# Do not inherit an auto-activated Conda environment. Python projects should use uv.
unset CONDA_DEFAULT_ENV CONDA_EXE CONDA_PREFIX CONDA_PROMPT_MODIFIER CONDA_PYTHON_EXE CONDA_SHLVL
path=("${(@)path:#/opt/homebrew/Caskroom/miniconda/base/bin}")
path=("${(@)path:#/opt/homebrew/Caskroom/miniconda/base/condabin}")

if command -v uv >/dev/null 2>&1; then
  export UV_PYTHON_PREFERENCE="managed"
fi

if command -v starship >/dev/null 2>&1; then
  eval "$(starship init zsh)"
fi
