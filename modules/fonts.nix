{
  delib,
  host,
  pkgs,
  ...
}:
let
  fonts = {
    packages = with pkgs; [
      noto-fonts
      noto-fonts-cjk-sans
      uiua386
    ];

    enableDefaultPackages = true;
  };
in
delib.module {
  name = "fonts";

  options = delib.singleEnableOption host.guiFeatured;

  nixos.ifEnabled = { inherit fonts; };
  darwin.ifEnabled = { inherit fonts; };
}
