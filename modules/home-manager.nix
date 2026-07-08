{
  delib,
  pkgs,
  config,
  lib,
  constants,
  moduleSystem,
  homeManagerUser,
  ...
}:
delib.module {
  name = "home-manager";

  myconfig.always.args.shared.homeconfig =
    if moduleSystem == "home" then config else config.home-manager.users.${homeManagerUser};

  nixos.always = {
    home-manager = {
      useUserPackages = true;
      useGlobalPkgs = true;
    };
  };

  home.always =
    let
      inherit (constants) username;
    in
    {
      home = {
        inherit username;
        homeDirectory =
          if pkgs.stdenv.isDarwin then lib.mkForce "/Users/${username}" else "/home/${username}";
        stateVersion = "25.11";

        sessionPath = [ "$HOME/.local/bin" ];
        sessionVariables = {
          COLORTERM = "truecolor";
        };
      };

      programs.home-manager.enable = true;
    };
}
