#!/bin/sh
# Spielt die dconf-Dumps ein. Danach PaperWM einmal aus-/einschalten.
cd "$(dirname "$0")"
dconf load /org/gnome/shell/extensions/paperwm/        < paperwm.dconf
dconf load /org/gnome/desktop/wm/keybindings/           < wm-keybindings.dconf
dconf load /org/gnome/shell/keybindings/                < shell-keybindings.dconf
dconf load /org/gnome/settings-daemon/plugins/media-keys/ < media-keys.dconf
dconf load /org/gnome/Ptyxis/                           < ptyxis.dconf
