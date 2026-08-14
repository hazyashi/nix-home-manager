{ config, lib, pkgs, nixgl, ... }: {



  qt = {
  enable = true;
  # platformTheme.name = "qt5ct";
  
 };
 home.packages = with pkgs; [
   kdePackages.breeze 
  ];
  home.sessionVariables = {
#    XDG_DATA_DIRS = "$XDG_DATA_DIRS:/usr/share:/usr/local/share";
#    QT_QPA_PLATFORMTHEME = "qt5ct";
  };
}
