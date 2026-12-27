# shellcheck disable=all

# > macOS:
# > brew install direnv eza fd font-symbols-only-nerd-font fzf jq ripgrep starship yq zoxide

# > Arch Linux:
# > sudo pacman -S --needed direnv eza fd ttf-nerd-fonts-symbols{,-common,-mono} fzf jq ripgrep starship yq zoxide

# > Customize Starship via preset:
# > starship preset plain-text-symbols -o ~/.config/starship.toml

# ----------------------------------------------------------------------------------------------------------------------
# ZSH

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Uncomment the following line to use case-sensitive completion.
CASE_SENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
zstyle ':omz:update' mode reminder

# Uncomment the following line to change how often to auto-update (in days).
zstyle ':omz:update' frequency 30

# You may need to manually set your language environment
export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
if [[ -n $SSH_CONNECTION ]]; then
    export EDITOR='vim'
else
    export EDITOR='nvim'
fi

plugins=(
    # battery
    # autoupdate              # https://github.com/tamcore/autoupdate-oh-my-zsh-plugins
    # you-should-use          # https://github.com/MichaelAquilina/zsh-you-should-use
    # zsh-syntax-highlighting # https://github.com/zsh-users/zsh-syntax-highlighting
    # direnv

    git
    gitfast
    zsh-autosuggestions # https://github.com/zsh-users/zsh-autosuggestions
    zsh-patina          # https://github.com/michel-kraemer/zsh-patina
)

ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE="20"
ZSH_AUTOSUGGEST_USE_ASYNC=1

autoload -U compinit && compinit

source $ZSH/oh-my-zsh.sh

# ----------------------------------------------------------------------------------------------------------------------
# Path

# Local bin
export PATH="${HOME}/.local/bin:$PATH"

# Go
export PATH="${HOME}/go/bin:$PATH"

# Krew
export PATH="${KREW_ROOT:-$HOME/.krew}/bin:$PATH"

# pnpm
export PATH="${HOME}/.local/share/pnpm/bin:$PATH"

# CUDA
if [[ "$(uname -s)" == "Linux" ]]; then
    export CUDA_HOME=/opt/cuda
    export PATH="${CUDA_HOME}/bin:$PATH"
fi

# ----------------------------------------------------------------------------------------------------------------------
# Sources

source <(fzf --zsh)
source <(kubectl completion zsh)
compdef kubecolor=kubectl

# ----------------------------------------------------------------------------------------------------------------------
# Aliases

alias la="eza -la --icons -s type"
alias ll="eza -ll --icons -s type"
alias ls="eza --icons -s type"
alias lll="eza -ll --icons -s type --loc --header"
alias tree="eza --tree --icons -s type"
alias kubectl="kubecolor"
alias k="kubectl"
alias kc="kubeconform"
alias vim="nvim"
alias sa="source ./.venv/bin/activate"
alias sd="deactivate"
alias gu="gitui"
alias cyberchef="docker run -it -p 127.0.0.1:8100:80 ghcr.io/gchq/cyberchef:10.24.0"
alias hx="helix"

if [[ "$(uname -s)" == "Linux" ]]; then
    alias zed="env -u WAYLAND_DISPLAY zeditor"
fi

# ----------------------------------------------------------------------------------------------------------------------
# Tools

export FZF_DEFAULT_COMMAND="fd --type file --follow --hidden --exclude .git --color=always"
export FZF_DEFAULT_OPTS="--ansi"
export KUBECOLOR_OBJ_FRESH="9h"

eval "$(zoxide init zsh)"
eval "$(starship init zsh)"
