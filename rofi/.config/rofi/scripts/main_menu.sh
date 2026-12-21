#!/usr/bin/env bash

script_dir="$HOME/.config/rofi/scripts"

output=$(
    find "$script_dir" -maxdepth 1 -type f -name '*.sh' -printf '%f\n' |
        sed 's/\.sh$//' |
        rofi -dmenu -p "> " -i
)

[[ -z "$output" ]] && exit 0

"$script_dir/$output.sh"

# audio.sh
# change_theme.sh
# files.sh
# htop.sh
# launcher.sh
# main_menu.sh
# nmtui.sh
# password-store.sh
# player.sh
# powermenu.sh
# settings.sh
# vpn.sh
