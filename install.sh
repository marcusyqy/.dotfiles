#!/bin/sh

link_nvim() {
    vimconfig="$HOME/.config/nvim"
    rm -rf $vimconfig
    ln -s $DOTFILES/nvim/ $vimconfig
}

link_tmux() {
    tmuxconfig="$HOME/.tmux.conf"
    rm $tmuxconfig
    ln -s $DOTFILES/tmux/.tmux.conf $tmuxconfig
}


link_wezterm() {
    weztermconfig="$HOME/.config/wezterm"
    rm -rf $weztermconfig
    ln -s $DOTFILES/wezterm $weztermconfig
}

link_pip() {
    pipconfig="$HOME/.config/pip"
    rm -rf $pipconfig
    ln -s $DOTFILES/pip $pipconfig
}

link_ghostty() {
    ghosttyconfig="$HOME/.config/ghostty"
    rm -rf $ghosttyconfig
    ln -s $DOTFILES/ghostty $ghosttyconfig
}

link_kitty() {
    kittyconfig="$HOME/.config/kitty"
    rm -rf $kittyconfig
    ln -s $DOTFILES/kitty $kittyconfig
}

link_vimrc() {
    rm $HOME/.vimrc
    mkdir -p $HOME/.vim/tmp
    mkdir -p $HOME/.vim/undodir
    ln -s $DOTFILES/.vimrc $HOME/.vimrc
}


link_neovide() {
    rm -rf $HOME/.config/neovide
    ln -s $DOTFILES/neovide $HOME/.config/neovide
}

link_zshrc() {
    rm $HOME/.zshrc
    ln -s $DOTFILES/.zshrc $HOME/.zshrc
}

link_bashrc() {
    rm $HOME/.bashrc
    ln -s $DOTFILES/.bashrc $HOME/.bashrc
}

link_claude() {
    mkdir -p $HOME/.claude

    rm -rf $HOME/.claude/rules
    rm $HOME/.claude/keybindings.json
    rm $HOME/.claude/settings.json

    ln -s $DOTFILES/claude/rules $HOME/.claude/rules
    ln -s $DOTFILES/claude/settings.json $HOME/.claude/settings.json
    ln -s $DOTFILES/claude/keybindings.json $HOME/.claude/keybindings.json
}

link_pi() {
    mkdir -p $HOME/.pi/agent
    rm $HOME/.pi/agent/keybindings.json
    rm $HOME/.pi/agent/settings.json
    ln -s $DOTFILES/pi/keybindings.json $HOME/.pi/agent/keybindings.json
    ln -s $DOTFILES/pi/settings.json $HOME/.pi/agent/settings.json
    ln -s $DOTFILES/pi/extensions $HOME/.pi/agent/extensions
    ln -s $DOTFILES/pi/themes $HOME/.pi/agent/themes
}

link_agents() {
    sh $DOTFILES/agents/link.sh
}

link_nvim
link_tmux
link_wezterm
link_pip
link_ghostty
link_kitty
link_vimrc
link_neovide
link_zshrc
link_bashrc
link_claude
link_pi
link_agents
