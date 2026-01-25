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
  programs.zsh.interactiveShellInit = ''
    if ! [ "$TERM" = "dumb" ] && [ -z "$BASH_EXECUTION_STRING" ]; then
      exec nu
    fi
  '';

  users.users.${vars.user} = {
    name = vars.user;
    home = "/Users/${vars.user}";
  };

  networking.hostName = "Daniels-MacBook-Air";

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
