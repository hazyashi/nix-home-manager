{ config, pkgs, lib, ...}: {
  home.packages = with pkgs; [
    # IDE's!!
    # jetbrains-toolbox
    # jetbrains.webstorm
    # jetbrains.pycharm
    # jetbrains.idea
    # jetbrains.datagrip
  ];

}
