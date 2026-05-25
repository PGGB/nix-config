{ delib, ... }:
delib.module {
  name = "programs.rclone";

  options = delib.singleEnableOption false;

  home.ifEnabled = {
    programs.rclone = {
      enable = true;
      remotes = {
        tower.config = {
          type = "smb";
          host = "tower";
        };
      };
    };
  };
}
