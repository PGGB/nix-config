{
  delib,
  host,
  pkgs,
  pkgs-unstable,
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
      extest.enable = true;
    };

    programs.gamescope = {
      enable = true;
      capSysNice = false;
    };

    environment.systemPackages = with pkgs; [
      pkgs-unstable.sgdboop
      mangohud
    ];
  };
}
