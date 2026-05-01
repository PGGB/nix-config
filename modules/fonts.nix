{
  delib,
  host,
  pkgs,
  ...
}:
let
  shared.fonts = {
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

  nixos.ifEnabled = shared;
  darwin.ifEnabled = shared;
}
