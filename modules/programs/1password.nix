{ delib, homeManagerUser, ... }:
delib.module {
  name = "programs._1password";

  options = delib.singleEnableOption false;

  nixos.ifEnabled = {
    programs._1password.enable = true;
    programs._1password-gui = {
      enable = true;
      polkitPolicyOwners = [ homeManagerUser ];
    };

    environment.etc = {
      "1password/custom_allowed_browsers" = {
        text = ''
          librewolf
        '';
        mode = "0755";
      };
    };
  };

  darwin.ifEnabled = {
    programs._1password.enable = true;
    programs._1password-gui.enable = true;
  };
}
