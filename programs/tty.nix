{ config, pkgs, ... }: {

  home.packages = with pkgs; [
   # cli utils
    git                # Version Control
    github-cli
    helix              # Text Editor
    starship           # Shell Prompt
    yt-dlp
    fastfetch
    hyfetch
    ncdu
    dust
    # tui utils
    btop-rocm          # System Monitor
    nvtopPackages.amd  # GPU Monitor
    htop               # Processes
    yazi               # File Manager
    superfile          # File Manager
    bluetuith          # Bluetooth Manager
    pulsemixer         # Audio Output
    termusic           # Music Player
    # Stupids
    oneko
    cmatrix

  ];  
}
