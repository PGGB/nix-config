{
  delib,
  pkgs,
  host,
  ...
}:
delib.module {
  name = "programs.desktop-tools";

  options = delib.singleEnableOption host.guiFeatured;

  nixos.ifEnabled = {
    environment.systemPackages = with pkgs; [
      adwaita-icon-theme
      ffmpeg-headless
      ffmpegthumbnailer
      amberol
      baobab
      file-roller
      gnome-calculator
      loupe
      # nautilus
      papers
      resources
      showtime
      simple-scan
      gnome-disk-utility
      luciole
    ];

    services.gvfs.enable = true;

    programs.nautilus-open-any-terminal = {
      enable = true;
      terminal = "monstar";
    };

    xdg.mime = {
      # defaultApplications = {
      #   "inode/directory" = "org.gnome.Nautilus.desktop";
      # };
      removedAssociations = {
        "inode/directory" = "io.bassi.Amberol.desktop";
      };
    };
  };
}
