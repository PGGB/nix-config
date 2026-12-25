{ delib, homeManagerUser, ... }:
delib.module {
  name = "user";

  nixos.always = {
    users = {
      groups.${homeManagerUser} = { };

      users.${homeManagerUser} = {
        isNormalUser = true;
        initialPassword = "ChangeMe";
        extraGroups = [
          "networkmanager"
          "wheel"
          "video"
          "audio"
          "input"
        ];
        linger = true;
      };
    };
  };

  darwin.always = {
    users.users.${homeManagerUser} = {
      name = homeManagerUser;
      home = "/Users/${homeManagerUser}";
    };

    system.primaryUser = homeManagerUser;
  };
}
