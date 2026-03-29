{
  inputs,
  pkgs,
  vars,
  ...
}:
{
  environment.systemPackages = [
    pkgs.nushell
  ];

  programs.zsh.enable = true;

  users.users.${vars.user} = {
    name = vars.user;
    home = "/Users/${vars.user}";
  };

  system.primaryUser = vars.user;
  homebrew.enable = true;

  networking.hostName = vars.hostname;

  system.defaults.CustomUserPreferences = {
    "com.apple.desktopservices" = {
      DSDontWriteNetworkStores = true;
      DSDontWriteUSBStores = true;
    };
  };

  # Necessary for using flakes on this system.
  nix.settings.experimental-features = "nix-command flakes";

  # Set Git commit hash for darwin-version.
  system.configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;

  # Enable Touch ID for sudo
  security.pam.services.sudo_local.touchIdAuth = true;

  # Used for backwards compatibility, please read the changelog before changing.
  # $ darwin-rebuild changelog
  system.stateVersion = 6;

  # The platform the configuration will be used on.
  nixpkgs.hostPlatform = "aarch64-darwin";
}
