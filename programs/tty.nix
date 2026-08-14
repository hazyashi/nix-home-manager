{ config, pkgs, ... }: {

  home.packages = with pkgs; [
   # cli utils
    git
    helix
    starship
    yt-dlp
    fastfetch
    hyfetch
    # tui utils
    btop-rocm # System Monitor
    nvtopPackages.amd
    htop
    yazi # Terminal File Manager
    superfile
    termusic

  ];  
}
