{ delib, constants, ... }:
delib.module {
  name = "programs._1password";

  options = delib.singleEnableOption false;

  nixos.ifEnabled = {
    programs._1password.enable = true;
    programs._1password-gui = {
      enable = true;
      polkitPolicyOwners = [ constants.username ];
    };
  };

  darwin.ifEnabled = {
    programs._1password.enable = true;
    programs._1password-gui.enable = true;
  };
}
