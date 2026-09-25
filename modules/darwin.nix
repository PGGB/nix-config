{
  delib,
  lib,
  inputs,
  host,
  ...
}:
delib.module {
  name = "darwin";

  darwin.always = {
    programs.zsh.enable = true;

    homebrew = {
      enable = true;
      enableFishIntegration = true;
      enableZshIntegration = true;

      brews = [
        "terminal-notifier"
      ];

      casks = [
        "space-rabbit"
      ];
    };

    system.defaults = {
      CustomUserPreferences = {
        "com.apple.desktopservices" = {
          DSDontWriteNetworkStores = true;
          DSDontWriteUSBStores = true;
        };

        "com.apple.finder" = {
          StandardViewSettings = {
            IconViewSettings = {
              arrangeBy = "name";
            };
          };
        };
      };

      controlcenter.BatteryShowPercentage = true;

      dock = {
        static-only = true;
        wvous-tl-corner = 2;
      };

      finder = {
        AppleShowAllExtensions = true;
        AppleShowAllFiles = true;
        FXDefaultSearchScope = "SCcf";
        ShowStatusBar = true;
        _FXSortFoldersFirst = true;
      };

      trackpad.Clicking = true;

      universalaccess = {
        reduceMotion = true;
      }
      # Unable to set this on work machines
      // lib.optionalAttrs (!host.workFeatured) {
        mouseDriverCursorSize = 2.0;
      };

      WindowManager.GloballyEnabled = true; # Stage Manager
    };

    system.keyboard = {
      enableKeyMapping = true;
      remapCapsLockToControl = true;
    };

    system.configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;
    security.pam.services.sudo_local.touchIdAuth = true;
    system.stateVersion = 6;
  };
}
