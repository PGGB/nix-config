{
  delib,
  inputs,
  pkgs,
  host,
  ...
}:
let
  pname = "es-de";
  version = inputs._meta.es-de.version;

  src = inputs.es-de;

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
