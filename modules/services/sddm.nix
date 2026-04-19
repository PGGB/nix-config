{ delib, pkgs, ... }:
delib.module {
  name = "services.sddm";

  options = delib.singleEnableOption false;

  nixos.ifEnabled = {
    environment.systemPackages = [
      (pkgs.catppuccin-sddm.override {
        flavor = "mocha";
        accent = "mauve";
        font = "Noto Sans";
        fontSize = "12";
      })
    ];
    services.displayManager.sddm = {
      enable = true;
      theme = "catppuccin-mocha-mauve";
      wayland.enable = true;
    };
  };
}
