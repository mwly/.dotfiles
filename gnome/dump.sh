#!/bin/sh
# Aktuelle GNOME-Einstellungen in die dconf-Dumps schreiben (vor dem Commit prüfen!)
cd "$(dirname "$0")"
dconf dump /org/gnome/shell/extensions/paperwm/ | grep -vE '^(restore-|last-used-display-server)' | sed '/^\[workspaces/,/^$/d' > paperwm.dconf
{ echo "# /org/gnome/desktop/wm/keybindings/"; dconf dump /org/gnome/desktop/wm/keybindings/; } > wm-keybindings.dconf
{ echo "# /org/gnome/shell/keybindings/"; dconf dump /org/gnome/shell/keybindings/; } > shell-keybindings.dconf
{ echo "# /org/gnome/settings-daemon/plugins/media-keys/"; dconf dump /org/gnome/settings-daemon/plugins/media-keys/; } > media-keys.dconf
{ echo "# /org/gnome/Ptyxis/"; dconf dump /org/gnome/Ptyxis/; } > ptyxis.dconf
