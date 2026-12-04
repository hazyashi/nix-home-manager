{ config, pkgs, ... }: {

  home.packages = with pkgs; [
    # Browser!!
    # librewolf
    # Text Editor!!
    # zed-editor
    # Image Viewer
    # qview
    # Document Viewer
    # llpp
    # Terminal Emulator!!
    # kitty
    # Download Clients!!
    # qbittorrent
    # General Utilities!!
    # gearlever      # Appimage Management # Fails to build on current flake.lock
    # warehouse      # Flatpak Management
    # openrgb        # RGB Lighting config
    # ktailctl       # Tailscale Gui

 ];  
}
