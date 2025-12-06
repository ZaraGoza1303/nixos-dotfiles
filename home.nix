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
      ];
      
      disabled-extensions = [];
    };

    "org/gnome/shell/extensions/dash2dock-lite" = {
      animate-icons-unmute = true;
      autohide-dash = true;
      running-indicator-style = 2;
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
      rebuild =  "sudo nixos-rebuild switch";
      neofetch = "fastfetch";
    };
  };

  programs.git = {
    enable = true;
    userName = "ZaraGoza1303";
    userEmail = "mantapucoco@gmail.com";
  }; 

  home.packages = with pkgs; [
    gnomeExtensions.dash2dock-lite
    gnomeExtensions.overview-background
    vscode
    go
    php
    fastfetch
    postman
    php84Packages.composer
  ];
}
