FROM docker.io/library/archlinux:latest

# Update/upgrade the Arch base
RUN pacman --noconfirm -Syu

# Unix tooling
RUN pacman --noconfirm -S curl direnv git gnupg htop httpie jq make rsync tree

# DX tooling
RUN pacman --noconfirm -S neovim sqlite sqlite-analyzer

# pi/Feynman
RUN pacman --noconfirm -S nodejs npm

RUN npm install -g @earendil-works/pi-coding-agent
RUN npm install -g @companion-ai/feynman

# ZSH as default
RUN pacman --noconfirm -S zsh
RUN chsh -s $(which zsh) $(whoami)
