{ config, pkgs, ... }:

{ 
  home.username = "farhan";
  home.homeDirectory = "/home/farhan";
  home.stateVersion = "25.11";

  dconf.settings = {
    "org/gnome/shell" = {
      disable-user-extensions = false;

      enabled-extensions = [
        "dash2dock-lite@icedman.github.com"
        "overviewbackground@github.com.orbitcorrection"
        "transparent-top-bar@ftpix.com"
        "CoverflowAltTab@palatis.blogspot.com"
        "compiz-alike-magic-lamp-effect@hermes83.github.com"
      ];
      
      disabled-extensions = [];
    };

    "org/gnome/shell/extensions/dash2dock-lite" = {
      animate-icons-unmute = true;
      autohide-dash = true;
      running-indicator-style = 2;
    }; 

    "com/ftpix/transparentbar" = {
      transparency = 10;
    };

    "org/gnome/shell/extensions/ncom/github/hermes83/compiz-alike-magic-lamp-effect" = {
      duration = 248.0;
    };

    "org/gnome/Console" = {
      use-system-font = false;
      custom-font = "JetBrainsMono Nerd Font 10";
      font-scale = 1.6000000000000005;
    };

    "org/gnome/desktop/interface" = {
       color-scheme = "prefer-dark";
       enable-hot-corners = false;
       dynamic-workspaces = false;
       show-battery-percentage = true;
    };

    "org/gnome/desktop/screensaver" = {
      lock-enabled = true;
      idle-activation-enabled = true;
    };

    "org/gnome/settings-daemon/plugins/media-keys" = {
      screensaver = ["<Super>l"];
      maximize=["<Alt>Return"];
      move-to-workspace-1=["<Shift><Super>1"];
      move-to-workspace-2=["<Shift><Super>2"];
      move-to-workspace-3=["<Shift><Super>3"];
      move-to-workspace-4=["<Shift><Super>4"];
      switch-to-workspace-1=["<Super>1"];
      switch-to-workspace-2=["<Super>2"];
      switch-to-workspace-3=["<Super>3"];
      switch-to-workspace-4=["<Super>4"];
      toggle-fullscreen=["F11"];

      custom-keybindings = [
        "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/"
        "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom1/"
      ];
    };

    "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0" = {
      binding="<Super>Return";
      command="kgx";
      name="Open Terminal";
    };

    "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom1" = {
      binding="<Shift><Super>F";
      command="firefox";
      name="Open Firefox";
    };


    "org/gnome/desktop/session" = {
      idle-delay = 1000; 
    };

  };

  programs.vscode = {
    enable = true;
    profiles.default = {
        userSettings = builtins.fromJSON(builtins.readFile ./vscode-settings/settings.json);
    };
  };
  
  programs.bash = {
    enable = true;
    shellAliases = {
      nigger =  "sudo nixos-rebuild switch --flake .";
      neofetch = "fastfetch";
    };
  };

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    extraLuaConfig = ''
    -- Setting Indentasi 
    vim.opt.tabstop = 2
    vim.opt.shiftwidth = 2
    vim.opt.expandtab = true

    -- Keymap biar geser kanan/kiri seleksinya gak hilang
    vim.keymap.set("v", ">", ">gv")
    vim.keymap.set("v", "<", "<gv")
  '';
  };

  programs.git = {
    enable = true;
    userName = "ZaraGoza1303";
    userEmail = "mantapucoco@gmail.com";
  }; 

  home.packages = with pkgs; [
    gnomeExtensions.dash2dock-lite
    gnomeExtensions.overview-background
    gnomeExtensions.transparent-top-bar-adjustable-transparency
    vscode
    go
    php
    fastfetch
    postman
    jetbrains.datagrip
  ];
}
