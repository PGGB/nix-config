{
  delib,
  host,
  pkgs,
  ...
}:
delib.module {
  name = "services.flatpak";

  options = delib.singleEnableOption host.guiFeatured;

  nixos.ifEnabled = {
    services.flatpak.enable = true;
    systemd.services.flatpak-repo = {
      wantedBy = [ "multi-user.target" ];
      path = [ pkgs.flatpak ];
      script = ''
        flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
      '';
    };

  };
}
