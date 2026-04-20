{
  delib,
  lib,
  pkgs,
  config,
  ...
}:
delib.module {
  name = "programs.ssh";

  options = delib.singleEnableOption config.myconfig.programs._1password.enable;

  home.always = {
    programs.ssh = {
      enable = true;
      enableDefaultConfig = false;

      matchBlocks."*" = {
        extraOptions = lib.mkMerge [
          (lib.mkIf pkgs.stdenv.isDarwin {
            IdentityAgent = ''"~/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"'';
          })
          (lib.mkIf pkgs.stdenv.isLinux {
            IdentityAgent = "~/.1password/agent.sock";
          })
        ];
      };
    };
  };
}
