{ config, pkgs, lib, ... }: {

  home.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    nerd-fonts.fira-code
    departure-mono
  ];
}
