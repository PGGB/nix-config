{ vars, ... }:
{
  imports = [
    ./common.nix
  ];

  home-manager.users.${vars.user} = {

    programs.niri.settings = {
      outputs."Virtual-1" = {
        scale = 2;
      };
    };
  };
}
