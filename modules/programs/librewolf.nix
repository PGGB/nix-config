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
        "app.update.auto" = false;
        "browser.startup.page" = 3; # restore previous session
        "browser.tabs.insertAfterCurrent" = true;
        "identity.fxaccounts.enabled" = true;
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
            {
              Name = "NixOS Wiki";
              URLTemplate = "https://wiki.nixos.org/w/index.php?search={searchTerms}";
              Method = "GET";
              IconURL = "https://wiki.nixos.org/favicon.ico";
              Alias = "nw";
              Description = "NixOS Wiki Search";
            }
            {
              Name = "NixOS Packages";
              URLTemplate = "https://search.nixos.org/packages?channel=unstable&query={searchTerms}";
              Method = "GET";
              IconURL = "https://nixos.org/favicon.svg";
              Alias = "np";
              Description = "NixOS Packages Search";
            }
            {
              Name = "NixOS Options";
              URLTemplate = "https://search.nixos.org/options?channel=unstable&query={searchTerms}";
              Method = "GET";
              IconURL = "https://nixos.org/favicon.svg";
              Alias = "no";
              Description = "NixOS Options Search";
            }
          ];
        };

        DisableAppUpdate = true;
      };
      darwinDefaultsId = "net.librewolf.librewolf.plist";
    };
  };
}
