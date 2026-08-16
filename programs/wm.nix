{ config, pkgs, lib, ... }: {

home.packages = with pkgs; [
# Window Manager!!
  # niri
# Shell!!
  # noctalia-shell
# Top Bar!!
  # waybar 
# lock screen!!
  # swaylock
# wallpaper!!
  # swaybg
# Notification Daemon
  # mako
  ];
}
