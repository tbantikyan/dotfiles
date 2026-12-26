#!/bin/bash

link_file() {
    local src=$1
    local dst=$2

    if [ -d "$dst" ] && [ ! -L "$dst" ]; then
        echo "Moving existing directory $dst to ${dst}.bak"
        mv "$dst" "${dst}.bak"
    fi

    ln -sfn "$src" "$dst"
}

link_file ~/dotfiles/nvim ~/.config/nvim

mkdir -p ~/.config/tmux
link_file ~/dotfiles/tmux.conf ~/.config/tmux/tmux.conf

cat << 'EOF' > ~/.zshrc
export ZSH="$HOME/.oh-my-zsh"
ZSH_CUSTOM="$HOME/dotfiles/zsh-custom"
ZSH_THEME="tb"
plugins=(git)

source $ZSH/oh-my-zsh.sh
EOF
