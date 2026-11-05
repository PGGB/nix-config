{
  delib,
  host,
  lib,
  pkgs,
  inputs,
  ...
}:
delib.module {
  name = "programs.librewolf";

  options = delib.singleEnableOption (host.guiFeatured && !host.workFeatured);

  darwin.ifEnabled = {
    nixpkgs.overlays = [ inputs.nixpkgs-firefox-darwin.overlay ];
  };

  home.ifEnabled = {
    programs.librewolf = {
      enable = true;
      package = lib.makeOverridable (_: pkgs.librewolf) { };
      settings = {
        "identity.fxaccounts.enabled" = true;
        "browser.startup.page" = 3;
        "app.update.auto" = false;
      };
      policies = {
        SearchEngines = {
          Default = "DuckDuckGo";
        };

        DisableAppUpdate = true;
      };
      darwinDefaultsId = "net.librewolf.librewolf.plist";
    };
  };
}
