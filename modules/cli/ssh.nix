{ vars, ... }:
{
  programs.ssh =
    let
      onePassPath =
        if vars.type == "nixosConfiguration" then
          "~/.1password/agent.sock"
        else
          ''"~/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"'';
    in
    {
      enable = true;
      enableDefaultConfig = false;

      matchBlocks."*" = {
        extraOptions = {
          IdentityAgent = onePassPath;
        };
      };
    };
}
