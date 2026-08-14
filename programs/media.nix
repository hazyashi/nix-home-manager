{ config, pkgs, ... }: {

home.packages = with pkgs; [
  # Music Players
  kdePackages.elisa # Local File Player
  feishin # Jellyfin / Navidrome Player
  ];  
}

