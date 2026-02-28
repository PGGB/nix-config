{
  programs.vicinae = {
    enable = true;
    systemd.enable = true;

    settings = {
      theme.name = "catppuccin-macchiato";
    };
  };
}
