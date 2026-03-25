{ lib, vars, ... }:
{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    matchBlocks."*" = {
      extraOptions = lib.mkMerge [
        (lib.mkIf (vars.type == "darwinConfigurations") {
          IdentityAgent = ''"~/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"'';
        })
        (lib.mkIf (vars.type == "nixosConfigurations") {
          IdentityAgent = "~/.1password/agent.sock";
        })
      ];
    };
  };
}
