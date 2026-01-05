{ pkgs, ... }:

{
  # Enable i3 as a window manager option
  services.xserver.windowManager.i3 = {
    enable = true;
    package = pkgs.i3;
  };

  # i3 packages
  environment.systemPackages = with pkgs; [
    i3status
    i3lock
    dmenu
    rofi
    feh
    picom  # compositor for transparency/effects
    xclip
    clipmenu
  ];
}
