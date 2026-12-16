{ pkgs, ... }:

let
  # screenshot [area|full]: saves to ~/Pictures/Screenshots and copies to clipboard
  screenshot = pkgs.writeShellScriptBin "screenshot" ''
    set -eu
    dir="$HOME/Pictures/Screenshots"
    mkdir -p "$dir"
    file="$dir/$(date +%Y-%m-%d_%H-%M-%S).png"

    if [ "''${1:-area}" = "area" ]; then
      geometry="$(${pkgs.slurp}/bin/slurp)" || exit 0
      ${pkgs.grim}/bin/grim -g "$geometry" "$file"
    else
      ${pkgs.grim}/bin/grim "$file"
    fi

    ${pkgs.wl-clipboard}/bin/wl-copy --type image/png < "$file"
    ${pkgs.libnotify}/bin/notify-send "Screenshot saved" "$file"
  '';
in
{
  home.packages = with pkgs; [
    screenshot
    grim
    slurp
    wl-clipboard
    libnotify
  ];
}
