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
      package =
        if pkgs.stdenv.hostPlatform.isLinux then
          pkgs.librewolf-bin
        else
          lib.makeOverridable (_: pkgs.librewolf) { };
      settings = {
        "identity.fxaccounts.enabled" = true;
        "browser.startup.page" = 3;
        "app.update.auto" = false;
      };
      policies = {
        SearchEngines = {
          Default = "Google";
          Add = [
            {
              Name = "Google";
              URLTemplate = "https://www.google.com/search?q={searchTerms}";
              Method = "GET";
              IconURL = "https://www.google.com/favicon.ico";
              Alias = "g";
              Description = "Google Search";
              SuggestURLTemplate = "https://www.google.com/complete/search?client=firefox&q={searchTerms}";
            }
          ];
        };

        DisableAppUpdate = true;
      };
      darwinDefaultsId = "net.librewolf.librewolf.plist";
    };
  };
}
