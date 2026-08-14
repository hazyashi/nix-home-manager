{ config, pkgs, ... }: {

  home.packages = with pkgs; [
    # Browser
    librewolf
    # Text Editor
    zed-editor
    # Media Player
    mpv
    # Terminal Emulator
    kitty
    # Download Clients
    qbittorrent
    # General Utilities
    gearlever      # Appimage Management
    warehouse      # Flatpak Management
    openrgb        # RGB Lighting config
    picard         # Music tagging 

 ];  
}
