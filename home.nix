{ config, pkgs, ... }:

{ 
  home.username = "farhan";
  home.homeDirectory = "/home/farhan";
  home.stateVersion = "25.11";
  programs.bash.enable = true;
  programs.git.enable = true;  
}
