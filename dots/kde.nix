{ config, lib, pkgs, nixgl, ... }: {

# QT IS PAIN

  qt = {
  enable = false;
  platformTheme.name = "qt6ct";
#  style.name = "darkly";
  };
 home.packages = with pkgs; [
   kdePackages.breeze
   kdePackages.breeze-icons
   kdePackages.qt6ct
   libsForQt5.qt5ct
   
  ];
  home.sessionVariables = {

  };
}

