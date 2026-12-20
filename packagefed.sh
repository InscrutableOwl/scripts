#!/bin/bash

sudo dnf update

sudo dnf install https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm

sudo dnf config-manager setopt fedora-cisco-openh264.enabled=1

sudo dnf update @core

sudo dnf install rpmfusion-free-release-tainted

sudo dnf install libdvdcss

sudo dnf install lolcat sl cowsay mpv mplayer eza innoextract gcc make git fastfetch btop vlc lame curl wget stow toilet figlet papirus-icon-theme bat libreoffice-math libreoffice-draw libreoffice-base dnf-plugins-core dejavu-fonts-all kvantum -y #gnome-tweaks gnome-extensions-app gnome-shell-extension-appindicator gnome-shell-extension-just-perfection gnome-shell-extension-dash-to-dock gnome-shell-extension-user-theme gnome-shell-extension-blur-my-shell -y

wget "https://repo.protonvpn.com/fedora-$(cat /etc/fedora-release | cut -d' ' -f 3)-stable/protonvpn-stable-release/protonvpn-stable-release-1.0.5-1.noarch.rpm"

sudo dnf install ./protonvpn-stable-release-1.0.5-1.noarch.rpm && sudo dnf check-update --refresh 

sudo dnf install proton-vpn-gnome-desktop

sudo flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

sudo dnf copr enable derisis13/ani-cli

sudo dnf install ani-cli

sudo dnf copr enable scottames/ghostty

sudo dnf install ghostty

#mkdir -p ~/.themes

mkdir -p ~/.local/share/sounds

mkdir -p ~/Pictures/Wallpapers

#mkdir -p ~/Pictures/avatars

mkdir -p ~/.config/ghostty

git clone https://github.com/InscrutableOwl/theming.git ~/theming

#sudo cp -r ~/theming/themes/* /usr/share/themes

sudo cp -r ~/theming/fonts/* /usr/share/fonts

sudo cp -r ~/theming/icons/* /usr/share/icons

#cp -r ~/theming/themes/* ~/.themes

cp -r ~/theming/sounds/* ~/.local/share/sounds

cp -r ~/theming/walls/* ~/Pictures/Wallpapers

cp ~/theming/bash_aliases ~/.bash_aliases

cp ~/theming/ghostty/config.ghostty ~/.config/ghostty

#cp -r ~/theming/avatars/* ~/Pictures/avatars

#flatpak install flathub com.mattjakeman.ExtensionManager

#flatpak install flathub io.github.realmazharhussain.GdmSettings

sudo dnf config-manager addrepo --from-repofile=https://brave-browser-rpm-release.s3.brave.com/brave-browser.repo

sudo dnf install brave-browser

echo "if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi" | tee --append ~/.bashrc

