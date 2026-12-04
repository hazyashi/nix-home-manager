{ config, pkgs, ... }: {

home.packages = with pkgs; [
  # Media Player!!
  # mpv

  # Image View & Editors!!
  # kdePackages.gwenview # Better as system package

  # Recording!!
  # obs-studio       # Best Installed on linux as FlatPak

  # Music Players!!
  # kdePackages.elisa  # Local File Player
  # feishin            # Jellyfin / Navidrome Player
  # strawberry         # local files, opensubsonic, and spotify client
  # General Utils!!
  # makemkv          # Better as System Package
  # picard             # Music Tagging
  ];  
}

