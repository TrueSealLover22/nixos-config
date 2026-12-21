# usage: swaync-btn <button> <status|run>
on=${SWAYNC_TOGGLE_STATE:-false}
key=/org/gnome/desktop/interface/color-scheme

open() {
  swaync-client -cp
  setsid -f "$@" >/dev/null 2>&1
}
check() { if "$@" >/dev/null 2>&1; then echo true; else echo false; fi; }

case "$1:$2" in
wifi:status) check test "$(nmcli radio wifi)" = enabled ;;
wifi:run) open foot -e nmtui ;;
bt:status) check grep -q "Powered: yes" <<<"$(bluetoothctl show)" ;;
bt:run) open blueman-manager ;;
airplane:status) check test "$(nmcli -t -f WIFI radio)" = disabled ;;
airplane:run) if [ "$on" = true ]; then nmcli radio all off; else nmcli radio all on; fi ;;
dnd:status) swaync-client -D ;;
dnd:run) if [ "$on" = true ]; then swaync-client -dn; else swaync-client -df; fi ;;
audio:status) check grep -q no <<<"$(pactl get-sink-mute @DEFAULT_SINK@)" ;;
audio:run) open pavucontrol ;;
dark:status) check grep -q dark <<<"$(dconf read $key)" ;;
dark:run) if [ "$on" = true ]; then dconf write $key "'prefer-dark'"; else dconf write $key "'prefer-light'"; fi ;;
idle:status) check systemctl --user -q is-active swayidle ;;
idle:run) if [ "$on" = true ]; then systemctl --user start swayidle; else systemctl --user stop swayidle; fi ;;
power:status) check test "$(powerprofilesctl get)" = power-saver ;;
power:run) if [ "$on" = true ]; then powerprofilesctl set power-saver; else powerprofilesctl set balanced; fi ;;
esac
