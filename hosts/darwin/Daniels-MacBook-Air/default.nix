{
  delib,
  inputs,
  ...
}:
delib.host {
  name = "Daniels-MacBook-Air";
  system = "aarch64-darwin";
  type = "laptop";

  features = [
    "cli"
    "gui"
  ];

  myconfig = {
    programs._1password.enable = true;
  };

  darwin = {
    programs.zsh.enable = true;
    homebrew.enable = true;
    networking.hostName = "Daniels-MacBook-Air";
    system.defaults.CustomUserPreferences = {
      "com.apple.desktopservices" = {
        DSDontWriteNetworkStores = true;
        DSDontWriteUSBStores = true;
      };
    };
    nix.settings.experimental-features = "nix-command flakes";
    system.configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;
    security.pam.services.sudo_local.touchIdAuth = true;
    system.stateVersion = 6;
  };
}
