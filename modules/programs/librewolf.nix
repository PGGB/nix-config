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

  options = delib.singleEnableOption host.guiFeatured;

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
      };
      policies = {
        SearchEngines = {
          Default = "DuckDuckGo";
        };
      };
    };
  };
}
