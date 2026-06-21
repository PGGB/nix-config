{ delib, host, ... }:
delib.module {
  name = "services.skhd";

  options = delib.singleEnableOption host.guiFeatured;

  darwin.ifEnabled = {
    services.skhd = {
      enable = true;
      skhdConfig = ''
        # focus window
        alt - h : yabai -m window --focus west
        alt - j : yabai -m window --focus south
        alt - k : yabai -m window --focus north
        alt - l : yabai -m window --focus east

        # swap managed window
        shift + alt - h : yabai -m window --swap west
        shift + alt - j : yabai -m window --swap south
        shift + alt - k : yabai -m window --swap north
        shift + alt - l : yabai -m window --swap east

        # move window (warp)
        ctrl + alt - h : yabai -m window --warp west
        ctrl + alt - j : yabai -m window --warp south
        ctrl + alt - k : yabai -m window --warp north
        ctrl + alt - l : yabai -m window --warp east

        # balance windows
        shift + alt - 0 : yabai -m space --balance

        # toggle window zoom
        alt - d : yabai -m window --toggle zoom-parent
        alt - f : yabai -m window --toggle zoom-fullscreen

        # toggle window split type
        alt - e : yabai -m window --toggle split

        # float / unfloat window and center on screen
        alt - t : yabai -m window --toggle float

        # toggle sticky, picture-in-picture
        alt - p : yabai -m window --toggle sticky --toggle pip

        # focus spaces
        alt - 1 : yabai -m space --focus 1
        alt - 2 : yabai -m space --focus 2
        alt - 3 : yabai -m space --focus 3
        alt - 4 : yabai -m space --focus 4
        alt - 5 : yabai -m space --focus 5
        alt - 6 : yabai -m space --focus 6
        alt - 7 : yabai -m space --focus 7
        alt - 8 : yabai -m space --focus 8
        alt - 9 : yabai -m space --focus 9
        cmd + alt - x : yabai -m space --focus recent

        # send window to space and follow
        shift + alt - 1 : yabai -m window --space 1; yabai -m space --focus 1
        shift + alt - 2 : yabai -m window --space 2; yabai -m space --focus 2
        shift + alt - 3 : yabai -m window --space 3; yabai -m space --focus 3
        shift + alt - 4 : yabai -m window --space 4; yabai -m space --focus 4
        shift + alt - 5 : yabai -m window --space 5; yabai -m space --focus 5
        shift + alt - 6 : yabai -m window --space 6; yabai -m space --focus 6
        shift + alt - 7 : yabai -m window --space 7; yabai -m space --focus 7
        shift + alt - 8 : yabai -m window --space 8; yabai -m space --focus 8
        shift + alt - 9 : yabai -m window --space 9; yabai -m space --focus 9

        # focus display
        ctrl + alt - n : yabai -m display --focus prev
        ctrl + alt - m : yabai -m display --focus next

        # send window to display and follow
        ctrl + cmd - n : yabai -m window --display prev; yabai -m display --focus prev
        ctrl + cmd - m : yabai -m window --display next; yabai -m display --focus next

        # move floating window
        shift + ctrl - a : yabai -m window --move rel:-40:0
        shift + ctrl - s : yabai -m window --move rel:0:40
        shift + ctrl - w : yabai -m window --move rel:0:-40
        shift + ctrl - d : yabai -m window --move rel:40:0

        # increase window size
        shift + alt - a : yabai -m window --resize left:-40:0
        shift + alt - s : yabai -m window --resize bottom:0:40
        shift + alt - w : yabai -m window --resize top:0:-40
        shift + alt - d : yabai -m window --resize right:40:0

        alt - return : osascript -e 'if running of application "Ghostty" then' -e 'tell application "System Events" to tell process "Ghostty" to click menu item "New Window" of menu "File" of menu bar 1' -e 'else' -e 'tell application "Ghostty" to activate' -e 'end if'
        ctrl + alt + shift - r : yabai --restart-service
      '';
    };
  };
}
