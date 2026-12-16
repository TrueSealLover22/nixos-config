{ ... }:

{
  programs.foot = {
    enable = true;
    settings = {
      main = {
        font = "JetBrainsMono Nerd Font:size=11";
        pad = "6x6";
      };
      # on an older foot, rename this section to "colors"
      colors-dark.background = "000000";
      colors-dark.alpha = 0.85;
    };
  };
}
