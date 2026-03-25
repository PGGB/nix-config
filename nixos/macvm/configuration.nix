{
  pkgs,
  vars,
  ...
}:
{
  imports = [
    ./hardware-configuration.nix
    ../common-configuration.nix
    ../../modules/nixos/niri/macvm.nix
    ../../modules/nixos/greetd.nix
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = vars.hostname; # Define your hostname.

  services.xserver.videoDrivers = [ "vmware" ];

  virtualisation.vmware.guest.enable = true;

  users.users.${vars.user} = {
    initialPassword = "ChangeMe";
    extraGroups = [
    ];
  };

  programs._1password.enable = true;
  programs._1password-gui = {
    enable = true;
    # Certain features, including CLI integration and system authentication support,
    # require enabling PolKit integration on some desktop environments (e.g. Plasma).
    polkitPolicyOwners = [ vars.user ];
  };

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  # environment.systemPackages = with pkgs; [
  # ];

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?
}
