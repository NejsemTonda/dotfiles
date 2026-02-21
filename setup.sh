#!/bin/bash
set USER = "vasa"
set -e

sudo pacman -Syu

sudo pacman -S firefox neovim alacritty pavucontrol pulseaudio i3blocks feh ly bluez bluez-utils pulseaudio-bluetooth pamixer python ipython pandoc discord zip unzip network-manager-applet fish xorg-xinput xorg-xset ripgrep iw xclip python-pip vlc acpi networkmanager-openvpn tldr man flameshot upower pdflatex texlive-core texlive-bin texlive-latexextra cmus libreoffice qbittorrent htop gimp npm

git clone https://aur.archlinux.org/packages/yay
cd yay
makepkg -si
cd ..

yay -S light laptop-mode-tools auto-cpufreq ttf-jetbrains-mono-nerd
sudo systemctl enable --now auto-cpufreq
fc-cache -fv

chsh -s /bin/fish

cp .config/* ~/.config/
sh -c 'curl -fLo "${XDG_DATA_HOME:-$HOME/.local/share}"/nvim/site/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
sudo usermod -aG video $USER

sudo systemctl enable bluetooth
touch ~/token

curl -fsSL https://claude.ai/install.sh | bash
npm install -g pyright
