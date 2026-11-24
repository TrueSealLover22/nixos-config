{ pkgs, ... }:
{
  home.stateVersion = "26.05";  # use the same value as system.stateVersion; don't change it later

  home.packages = with pkgs; [
    ripgrep
    fd
  ];

  programs.git = {
  enable = true;
  settings = {
    user.name = "dimorgan";
    user.email = "andiahmadfahryza@gmail.com";
  };
};
  programs.bash.enable = true;
}
