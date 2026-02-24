{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # default icon theme
    adwaita-icon-theme

    # video thumbnails
    ffmpeg-headless
    ffmpegthumbnailer

    amberol # audio player
    baobab # disk usage
    file-roller # archive manager
    gnome-calculator # calculator
    loupe # image viewer
    nautilus # file manager
    papers # document viewer
    resources # system monitor
    showtime # video player
    simple-scan # document scanner
    gnome-disk-utility
  ];

  services.gvfs.enable = true;

  xdg.mime = {
    defaultApplications = {
      "inode/directory" = "org.gnome.Nautilus.desktop";
    };
    removedAssociations = {
      "inode/directory" = "io.bassi.Amberol.desktop";
    };
  };

  programs.nautilus-open-any-terminal = {
    enable = true;
    terminal = "ghostty";
  };
}
