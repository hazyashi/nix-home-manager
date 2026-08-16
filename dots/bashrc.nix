{ config, pkgs, lib, ...}: {
  # Bashrc Config
  programs.bash.enable = true;
  programs.bash.initExtra = builtins.readFile ./ashibashrc;
}
