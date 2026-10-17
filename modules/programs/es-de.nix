{
  delib,
  pkgs,
  host,
  ...
}:
let
  pname = "es-de";
  version = "3.5.0";

  src = pkgs.fetchurl {
    url = "https://gitlab.com/api/v4/projects/es-de%2Femulationstation-de/packages/generic/ES-DE_Stable/${version}/ES-DE_x64.AppImage";
    hash = "sha256-q8KZmhI4X4V3W9P5hvqJHHa2nfN5H3wS5MeDzzw2MPU=";
  };

  appimageContents = pkgs.appimageTools.extract { inherit pname version src; };
  program = pkgs.appimageTools.wrapType2 {
    inherit pname version src;
    extraInstallCommands = ''
      install -m 444 -D ${appimageContents}/usr/share/applications/org.es_de.frontend.desktop \
        $out/share/applications/org.es_de.frontend.desktop
      install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/scalable/apps/org.es_de.frontend.svg \
        $out/share/icons/hicolor/scalable/apps/org.es_de.frontend.svg
    '';
  };
in
delib.module {
  name = "programs.es-de";

  options = delib.singleEnableOption host.gamesFeatured;

  nixos.ifEnabled = {
    environment.systemPackages = [ program ];
  };
}
