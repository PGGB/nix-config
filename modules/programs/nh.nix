{
  delib,
  constants,
  ...
}:
let
  flakePath = "/home/${constants.username}/nix-config";
  darwinFlakePath = "/Users/${constants.username}/nix-config";
in
delib.module {
  name = "programs.nh";

  options = delib.singleEnableOption true;

  nixos.ifEnabled = {
    programs.nh = {
      enable = true;
      flake = flakePath;
      clean = {
        enable = true;
        dates = "weekly";
        extraArgs = "--keep 10 --keep-since 30d --optimise";
      };
    };
  };

  darwin.ifEnabled = {
    programs.nh = {
      enable = true;
      flake = darwinFlakePath;
      clean = {
        enable = true;
        dates = "weekly";
        extraArgs = "--optimise";
      };
    };
  };

  home.ifEnabled = {
    programs.nh = {
      enable = true;
      flake = flakePath;
      darwinFlake = darwinFlakePath;
      clean = {
        enable = true;
        dates = "weekly";
        extraArgs = "--optimise";
      };
    };
  };
}
