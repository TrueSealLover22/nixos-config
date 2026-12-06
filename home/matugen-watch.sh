dir="$HOME/.cache/serpantinum/wallpaper"
file="$dir/current_eDP-1"

run() {
  local wall
  if [ -L "$file" ]; then wall="$(readlink -f "$file")"; else wall="$(<"$file")"; fi
  [ -f "$wall" ] || { echo "not a file: $wall" >&2; return; }
  matugen image "$wall" -m dark -t scheme-tonal-spot --source-color-index 0 >/dev/null
}

inotifywait -m -q -e close_write,moved_to,create --format '%f' "$dir" |
while read -r f; do
  [ "$f" = "current_eDP-1" ] || continue
  sleep 1                              # let the shell's own matugen run finish
  while read -r -t 0.3 _; do :; done   # swallow duplicate events from the same change
  run
done
