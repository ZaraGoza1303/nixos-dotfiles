{config, lib, pkgs, inputs, ... }:

let
  walpaper = pkgs.runCommand "LockScreen.png" {} '' 
    cp ${./sddm/LockScreen.png} $out
  '';

  sddm-theme = inputs.silentSDDM.packages.${pkgs.system}.default.override {
    theme = "default";
    extraBackgrounds = [ walpaper ];
    theme-overrides = {
      "LoginScreen" = {
        background = "LockScreen.png";
      };

      "LockScreen" = {
        background = "LockScreen.png";
      }; 
    };
  };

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
  networking.firewall.allowedTCPPorts = [80 443];

  # Set your time zone.
  time.timeZone = "Asia/Jakarta";

  # Enable the X11 windowing system.
  services.xserver = {
    enable = true;
    autoRepeatDelay = 200;
    autoRepeatInterval = 35;
  };
 
  # Sddm Theme Light
  qt.enable = true;
    services.displayManager.sddm = {
      package = pkgs.kdePackages.sddm; 
      enable = true;
      theme = sddm-theme.pname;
      extraPackages = sddm-theme.propagatedBuildInputs;
       settings = {
         General = {
           GreeterEnvironment = "QML2_IMPORT_PATH=${sddm-theme}/share/sddm/themes/${sddm-theme.pname}/components/,QT_IM_MODULE=qtvirtualkeyboard";
           InputMethod = "qtvirtualkeyboard";
        };
     };
  };

  services.xserver.desktopManager.gnome.enable = true;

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

  # Disable Apache, Mysql In Startup
  systemd.services.httpd.wantedBy = lib.mkForce [];
  systemd.services.mysql.wantedBy = lib.mkForce [];

  # Enable touchpad support (enabled default in most desktopManager).
  services.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.farhan = {
    isNormalUser = true;
    extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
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
    sddm-theme
    feh
    nix-prefetch-git
    dos2unix
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];
  
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true; 

  system.stateVersion = "25.11"; 

}

