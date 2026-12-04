{ config, pkgs, nixgl, ... }: {

  home.packages = with pkgs; [
  # on Non NixOS Systems, graphics drivers are a pain to deal with.
  # Keep Steam and Other Game Launchers installed as system packages or
  # wrap in nixgl.
  # This File will also just act as a text file for all the software I install for games,
  # Even if I dont use the nix package.

  # Launchers !!
  # steam
  # heroic
  # itch
  # prismlauncher
  # xivlauncher
  # sober - Not in Nixpkgs!!
  
  # Emulators !!
  # retroarch      # All in one
  # dolphin-emu  # Wii / Gamecube
  # cemu         # Wii U
  # azahar       # 3DS                 
  # mgba           # Gba
  # ppsspp       # PSP
  # ryujinx-canary # Switch - Not in Nixpkgs!!
  # shadps4      # PS4
  #rpcs3          # PS3
  #pcsx2          # PS2
  # snes9x         # snes
  # Compatibility !!
  # protonplus
  # protontricks

  # Misc
  # cutentr
  # mcaselector
  # chiaki-ng
  ]; 
}
