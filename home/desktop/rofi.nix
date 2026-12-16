{ pkgs, ... }:

{
  programs.rofi = {
    enable = true;
    package = pkgs.rofi;
    settings = {
      font = "JetBrainsMono Nerd Font 11";
      terminal = "${pkgs.foot}/bin/foot";
    };
    theme = "${pkgs.writeText "sharp.rasi" ''
      * {
        background-color: #000000;
        text-color: #ffffff;
        border-radius: 0px;
      }
      window   { width: 480px; border: 1px; border-color: #ffffff; }
      inputbar { padding: 10px; children: [ prompt, entry ]; spacing: 8px; }
      listview { lines: 8; padding: 4px; }
      element  { padding: 6px 8px; }
      element selected { background-color: #ffffff; text-color: #000000; }
      element-text { background-color: inherit; text-color: inherit; }
    ''}";
  };
}
