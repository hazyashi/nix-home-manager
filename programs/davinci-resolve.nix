{ config, pkgs, ... }:
{
  home.packages = with pkgs; [
    # davinci-resolve
    # openshot-qt
    # flowblade
  ];
}
