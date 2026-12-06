{ config, pkgs, lib, ... }: {
# Git Config
  programs.git = {
    enable = true;
    settings = {
      user.name = "ashi";
      user.email = "hazyashi@proton.me";
      init.defaultBranch = "main";
      };
    };
    programs.gh.enable = true;  
}
