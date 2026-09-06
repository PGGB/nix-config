{ delib, inputs, ... }:
delib.module {
  name = "darwin";

  darwin.always = {
    programs.zsh.enable = true;
    homebrew.enable = true;

    system.defaults.CustomUserPreferences = {
      "com.apple.desktopservices" = {
        DSDontWriteNetworkStores = true;
        DSDontWriteUSBStores = true;
      };
    };

    # Stage Manager
    system.defaults.WindowManager.GloballyEnabled = true;

    system.configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;
    security.pam.services.sudo_local.touchIdAuth = true;
    system.stateVersion = 6;
  };
}
