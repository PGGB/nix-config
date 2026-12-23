{
  delib,
  host,
  pkgs,
  ...
}:
delib.module {
  name = "programs.steam";

  options = delib.singleEnableOption host.gamesFeatured;

  nixos.ifEnabled = {
    programs.steam = {
      enable = true;
      protontricks.enable = true;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
      localNetworkGameTransfers.openFirewall = true;
      extraPackages = [ pkgs.libsecret ];
      extraCompatPackages = [ pkgs.proton-ge-bin ];
      # we don't need it with Umbriel
      # extest.enable = true;
    };

    programs.gamescope = {
      enable = true;
      capSysNice = false;
    };

    environment.systemPackages = with pkgs; [
      sgdboop
      mangohud
      wl-clipboard-x11
    ];
  };
}
