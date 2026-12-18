#!/bin/bash

sudo apt update && sudo apt upgrade -y

sudo apt install lolcat sl cowsay fortunes fortune-mod mpv mplayer innoextract build-essential gcc make git eza nala fastfetch btop vlc cmatrix lame curl wget stow toilet figlet bat papirus-icon-theme mint-backgrounds-* libreoffice-base libreoffice-math -y

#sudo apt install libdvd-pkg regionset -y
#sudo dpkg-reconfigure libdvd-pkg 

wget https://repo.protonvpn.com/debian/dists/stable/main/binary-all/protonvpn-stable-release_1.0.10_all.deb

sudo dpkg -i ./protonvpn-stable-release_1.0.10_all.deb && sudo apt update -y

sudo apt install proton-vpn-gnome-desktop -y

#sudo apt remove peg-e swell-foop -y

/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/mkasberg/ghostty-ubuntu/HEAD/install.sh)"

mkdir -p ~/.themes

mkdir -p ~/.local/share/sounds

mkdir -p ~/Pictures/Wallpapers

mkdir -p ~/Pictures/avatars

mkdir -p ~/.config/ghostty

git clone https://github.com/InscrutableOwl/theming.git ~/theming

sudo cp -r ~/theming/themes/* /usr/share/themes

sudo cp -r ~/theming/fonts/* /usr/share/fonts

sudo cp -r ~/theming/icons/* /usr/share/icons

cp -r ~/theming/themes/* ~/.themes

cp -r ~/theming/sounds/* ~/.local/share/sounds

cp -r ~/theming/walls/* ~/Pictures/Wallpapers

cp -r ~/theming/avatars ~/Pictures/avatars

cp -r ~/theming/ghostty/* ~/.config/ghostty

cp ~/theming/bash_aliases ~/.bash_aliases

sudo cp ~/theming/walls/mint-gruv.png /usr/share/backgrounds

sudo cp ~/theming/walls/mint-drac.png /usr/share/backgrounds
