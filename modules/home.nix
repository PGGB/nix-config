{
  delib,
  pkgs,
  lib,
  ...
}:
delib.module {
  name = "home";

  home.always =
    { myconfig, ... }:
    let
      inherit (myconfig.constants) username;
    in
    {
      home = {
        username = lib.mkForce username;
        homeDirectory =
          if pkgs.stdenv.isDarwin then lib.mkForce "/Users/${username}" else "/home/${username}";
        stateVersion = "25.11";
      };

      programs.home-manager.enable = true;
    };
}
