{config, lib, pkgs, inputs, ... }:

let
  grub-theme = pkgs.stdenv.mkDerivation {
    pname = "nixos-grub";
    version = "1.0";

    src = pkgs.fetchFromGitHub {
      owner = "Coopydood";
      repo = "HyperFluent-GRUB-Theme";
      rev = "50a69ef1c020d1e4e69a683f6f8cf79161fb1a92";
      hash = "sha256-l6oZqo6ATv9DWUKAe3fgx3c12SOX0qaqfwd3ppcdUZk=";
    };

    installPhase = ''
        mkdir -p $out
        cp -r * $out/ 
      '';
    };

in
{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = false;
  boot.loader.grub = {
    enable = true;
    efiSupport = true;
    device = "nodev";
    useOSProber = true;
    theme = "${grub-theme}/nixos";
  };


  boot.loader.efi.canTouchEfiVariables = true;
  boot.supportedFilesystems = ["ntfs"];

  networking.hostName = "nixos"; 

  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager.enable = true;
  #networking.nameservers = ["0.0.0.0" "1.1.1.1"];
  networking.firewall.allowedTCPPorts = [80 443];

  # Set your time zone.
  time.timeZone = "Asia/Jakarta";

  # Enable the X11 windowing system.
  services.xserver = {
    enable = true;
    autoRepeatDelay = 200;
    autoRepeatInterval = 35;
  };

  # Use Gnome
  services.desktopManager.gnome.enable = true;
  services.displayManager.gdm.enable = true;

  # Enable sound.
  services.pulseaudio.enable = false;
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  # Enable Apache
  services.httpd = {
    enable = true;
    adminAddr = "admin@localhost";
    enablePHP = true;
    virtualHosts = {
      "localhost" = {
        documentRoot = "/var/www/html";
      };
    };

    extraConfig = ''
      <Directory "/var/www/html">
        AllowOverride All
      </Directory>
    '';
  };

  # Enable Mysql
  services.mysql = {
    enable = true;
    package = pkgs.mariadb;
  };

  # Enable PostgreSQL
  services.postgresql = {
    enable = true;
    ensureDatabases = [ "mydatabase" ];
    authentication = pkgs.lib.mkOverride 10 ''
      #type database  DBuser  auth-method
      local all       all     trust
      host    all     all     127.0.0.1/32     trust
      host  all      all     ::1/128        trust
    '';
  };

  # Disable Apache, Mysql In Startup
  systemd.services.httpd.wantedBy = lib.mkForce [];
  systemd.services.mysql.wantedBy = lib.mkForce [];
  systemd.services.postgresql.wantedBy = lib.mkForce [];

  virtualisation.docker = {
  enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  services.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.farhan = {
    isNormalUser = true;
    extraGroups = [ "wheel" "docker" ];
    packages = with pkgs; [
      tree
    ];
  };

  programs.firefox.enable = true; 
  nixpkgs.config.allowUnfree = true;
 
  environment.systemPackages = with pkgs; [
    neovim
    wget
    git
    ntfs3g
    php84Packages.composer
    feh
    nix-prefetch-git
    dos2unix
    gdm-settings
    gcc
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];
  
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  system.stateVersion = "25.11"; 
}

