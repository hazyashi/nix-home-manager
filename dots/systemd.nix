{ config, lib, pkgs, ...}: {

  systemd.user.services.mako = {
    Service = {
      ExecCondition = ''/bin/sh -c '[ "$XDG_CURRENT_DESKTOP" = "niri"]' '';
    };
  };
  
}
