{ config, lib, pkgs, nixgl, ... }: {

 imports = [
   
  # Desktop Settings
  ./dots/kde.nix
  # Program imports
  ./programs/utils.nix       # General Utilities
  ./programs/tty.nix         # Cli & Tui Programs
  ./programs/media.nix       # Multimedia Programs
  #./programs/davinci-resolve.nix
  ];
  # GPU & Hardware Accelleration
  targets.genericLinux.enable = true;
  targets.genericLinux.gpu.enable = true;
  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = "kanade";
  home.homeDirectory = "/home/kanade";
  # XDG user Dirs & Desktop Entries
  home.activation.linkDesktopApplications = {
    after = [
      "writeBoundary"
      "createXdgUserDirectories"
    ];
    before = [ ];
    data = ''
      rm -rf ${config.xdg.dataHome}/nix-desktop-files/applications
      mkdir -p ${config.xdg.dataHome}/nix-desktop-files/applications
      cp -Lr ${config.home.homeDirectory}/.nix-profile/share/applications/* ${config.xdg.dataHome}/nix-desktop-files/applications/
    '';
  };
  # xdg
  xdg.enable = true;
  xdg.mime.enable = true;
    xdg.systemDirs.data = [ 
    "${config.xdg.dataHome}/nix-desktop-files" 
    "/usr/share"
    "/usr/local/share"
  ];
  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "26.05"; # Please read the comment before changing.

  # Packages
  nixpkgs.config.allowUnfree = true; # Allow Proprietary Software
  nixpkgs.config.allowUnfreePredicate = (_:true);
  home.packages = with pkgs; [ # I organize Packages into the /programs directory !!
    
    # # It is sometimes useful to fine-tune packages, for example, by applying
    # # overrides. You can do that directly here, just don't forget the
    # # parentheses. Maybe you want to install Nerd Fonts with a limited number of
    # # fonts?
    # (pkgs.nerdfonts.override { fonts = [ "FantasqueSansMono" ]; })

    # # You can also create simple shell scripts directly inside your
    # # configuration. For example, this adds a command 'my-hello' to your
    # # environment:
    # (pkgs.writeShellScriptBin "my-hello" ''
    #   echo "Hello, ${config.home.username}!"
    # '')
  ];
  # General Dot File Symlinks
  xdg.configFile."fastfetch".source = ./dots/fastfetch;
  xdg.configFile."niri".source = ./dots/niri;
  xdg.configFile."helix".source = ./dots/helix;
  xdg.configFile."superfile".source = ./dots/superfile;
  # Bashrc Config
  programs.bash.enable = true;
  programs.bash.initExtra = builtins.readFile ./dots/ashibashrc;
  # Git Config
  programs.git = {
    enable = true;
    settings = {
      user.name = "ashi";
      user.email = "hazyashi@proton.me";
      init.defaultBranch = "main";
     };
    };
  # Starship Config
  programs.starship = {
    enable = true;
    # Configuration written to ~/.config/starship.toml
    settings = {
      # add_newline = false;
      # character = {
      #   success_symbol = "[➜](bold green)";
      #   error_symbol = "[➜](bold red)";
      # };
      # package.disabled = true;
    };
  };
  # Home Manager is pretty good at managing dotfiles. The primary way to manage
  # plain files is through 'home.file'.
  home.file = {
    # # Building this configuration will create a copy of 'dotfiles/screenrc' in
    # # the Nix store. Activating the configuration will then make '~/.screenrc' a
    # # symlink to the Nix store copy.
    # ".screenrc".source = dotfiles/screenrc;

    # # You can also set the file content immediately.
    # ".gradle/gradle.properties".text = ''
    #   org.gradle.console=verbose
    #   org.gradle.daemon.idletimeout=3600000
    # '';
  };
  
  # Home Manager can also manage your environment variables through
  # 'home.sessionVariables'. These will be explicitly sourced when using a
  # shell provided by Home Manager. If you don't want to manage your shell
  # through Home Manager then you have to manually source 'hm-session-vars.sh'
  # located at either
  #
  #  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  ~/.local/state/nix/profiles/profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  /etc/profiles/per-user/kanade/etc/profile.d/hm-session-vars.sh
  #
  home.sessionVariables = {
     EDITOR = "hx";
  };
  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
