{ delib, constants, ... }:
let
  inherit (constants) username;
in
delib.module {
  name = "user";

  nixos.always = {
    users = {
      groups.${username} = { };

      users.${username} = {
        isNormalUser = true;
        initialPassword = "ChangeMe";
        extraGroups = [
          "networkmanager"
          "wheel"
          "video"
          "audio"
          "input"
        ];
      };
    };
  };

  darwin.always = {
    users.users.${username} = {
      name = username;
      home = "/Users/${username}";
    };

    system.primaryUser = username;
  };
}
