{ ... }:

{
  programs.foot = {
    enable = true;
    settings = {
      main = {
        include = "~/.config/foot/colors.ini";
        font = "GohuFont 14 Nerd Font:pixelsize=14";
        pad = "8x8";
      };
      # on an older foot, rename this section to "colors"
      colors-dark.background = "000000";
      colors-dark.alpha = 1;
    };
  };
}
