{
  delib,
  pkgs,
  ...
}:
delib.module {
  name = "common";
  nixos.always = {
    boot.loader.systemd-boot.configurationLimit = 20;

    networking.networkmanager.enable = true;
    time.timeZone = "Europe/Berlin";
    i18n.defaultLocale = "en_US.UTF-8";
    i18n.extraLocaleSettings = {
      LC_ADDRESS = "de_DE.UTF-8";
      LC_IDENTIFICATION = "de_DE.UTF-8";
      LC_MEASUREMENT = "de_DE.UTF-8";
      LC_MONETARY = "de_DE.UTF-8";
      LC_NAME = "de_DE.UTF-8";
      LC_NUMERIC = "de_DE.UTF-8";
      LC_TELEPHONE = "de_DE.UTF-8";
      LC_TIME = "de_DE.UTF-8";
    };

    services.xserver.xkb = {
      layout = "us";
      variant = "altgr-intl";
    };

    programs.zsh.enable = true;
    programs.nix-ld.enable = true;

    programs.appimage = {
      enable = true;
      binfmt = true;
    };

    environment.systemPackages = with pkgs; [
      helix
      home-manager
    ];

    services.gnome.gnome-keyring.enable = true;

    services.logind.settings.Login.HandlePowerKey = "ignore";
  };
}
