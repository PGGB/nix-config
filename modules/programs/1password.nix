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
  };

  darwin.ifEnabled = {
    programs._1password.enable = true;
    programs._1password-gui.enable = true;
  };
}
