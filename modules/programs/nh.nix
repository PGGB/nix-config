{
  delib,
  homeManagerUser,
  ...
}:
let
  flakePath = "/home/${homeManagerUser}/nix-config";
  darwinFlakePath = "/Users/${homeManagerUser}/nix-config";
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
        extraArgs = "--keep 10 --keep-since 30d --keep-one --optimise";
      };
    };
  };

  home.ifEnabled = {
    programs.nh = {
      enable = true;
      flake = flakePath;
      darwinFlake = darwinFlakePath;
    };
  };
}
