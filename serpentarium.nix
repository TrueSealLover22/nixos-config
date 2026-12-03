{ stdenvNoCC }:
stdenvNoCC.mkDerivation {
  pname = "serpentarium-sddm-theme";
  version = "1.0";
  src = ./serpentarium-sddm-theme;
  dontBuild = true;
  installPhase = ''
    mkdir -p $out/share/sddm/themes/serpentarium
    cp -r * $out/share/sddm/themes/serpentarium/
  '';
}
