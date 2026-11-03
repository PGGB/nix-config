{
  delib,
  host,
  pkgs,
  ...
}:
delib.module {
  name = "programs.fzf";

  options = delib.singleEnableOption host.cliFeatured;

  home.ifEnabled = {
    home.packages = [ pkgs.fd ];

    programs.fzf = {
      enable = true;
      defaultCommand = "fd --type f";
      fileWidget.command = "fd --type f";
      changeDirWidget.command = "fd --type d";
      historyWidget.command = "";
    };
  };
}
