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
      uiua386
    ];
  };
in
delib.module {
  name = "fonts";

  options = delib.singleEnableOption host.guiFeatured;

  nixos.ifEnabled = { inherit fonts; };
  darwin.ifEnabled = { inherit fonts; };
}
