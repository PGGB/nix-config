{
  delib,
  host,
  pkgs,
  ...
}:
let
  packages = with pkgs; [
    noto-fonts
    noto-fonts-cjk-sans
    ubuntu-sans
    uiua386
  ];
in
delib.module {
  name = "fonts";

  options = delib.singleEnableOption host.guiFeatured;

  nixos.ifEnabled = {
    fonts = {
      inherit packages;
      enableDefaultPackages = true;
    };
  };
  darwin.ifEnabled.fonts = { inherit packages; };
}
