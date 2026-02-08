# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, lib, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Use the systemd-boot EFI boot loader.
  #boot.loader.systemd-boot.enable = true;
  boot.loader.grub = {
    enable = true;
    device = "/dev/sda";
    efiSupport = true;
    efiInstallAsRemovable = true;
  };

  boot.loader.efi.canTouchEfiVariables = false;
  boot.loader.efi.efiSysMountPoint = "/boot";

  networking.hostName = "brick"; 

  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "America/New_York";

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Select internationalisation properties.
  # i18n.defaultLocale = "en_US.UTF-8";
  # console = {
  #   font = "Lat2-Terminus16";
  #   keyMap = "us";
  #   useXkbConfig = true; # use xkb.options in tty.
  # };

  # Enable the X11 windowing system.
  # services.xserver.enable = true;


 #BLUETOOTH
 hardware.bluetooth.enable = true;

  # GRAPHICS

  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      intel-vaapi-driver
      libvdpau-va-gl
      intel-media-driver
    ];
  };

  # Configure keymap in X11
  # services.xserver.xkb.layout = "us";
  # services.xserver.xkb.options = "eurosign:e,caps:escape";

  # Enable CUPS to print documents.
  # services.printing.enable = true;

  # SOUND
  # services.pulseaudio.enable = true;
  # OR
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  services.libinput.enable = true;


  # Enable Touchscreen support
  nixpkgs.overlays = [
    (self: super: {
      lisgd = super.lisgd.overrideAttrs (old: {
        postPatch = (old.postPatch or "") + ''
	  cp ${/etc/nixos/suckless/lisgd/config.h} config.h
	'';
      });
    })
  ];


  # ENV
  environment.sessionVariables = {
    EDITOR = "nvim";
    GOPATH = "/var/go";
  };

  # Put dynamic libararies in FHS location
  programs.nix-ld.enable = true;

  # PROGRAMS


  # SERVICES

  services.acpid.enable = true;
  services.power-profiles-daemon.enable = true;

  # WM
  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.w1shnder = {
    isNormalUser = true;
    extraGroups = [ "wheel" "network" "video" "input" ]; # Enable ‘sudo’ for the user.
    packages = with pkgs; [
      tree 
      gimp
      bottom
    ];
  };

  # programs.firefox.enable = true;
  programs.nano.enable = false;  

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
    foot
    neovim
    gcc
    clang
    zig
    go
    python3 
    gnumake
    wget 
    git
    lua51Packages.lua
    lua51Packages.luarocks
    tree-sitter
    tree-sitter-grammars.tree-sitter-c
    tree-sitter-grammars.tree-sitter-zig
    tree-sitter-grammars.tree-sitter-go 
    tree-sitter-grammars.tree-sitter-nix
    tree-sitter-grammars.tree-sitter-lua
    tree-sitter-grammars.tree-sitter-python
    tree-sitter-grammars.tree-sitter-javascript
    unzip
    chromium
    mako
    wvkbd
    lisgd
    waybar
    wofi
    fastfetch
    htop
    gruvbox-gtk-theme
  ];

  # FONTS
  fonts.packages = with pkgs; [
    #nerd-fonts.iosevka
    nerd-fonts.zed-mono
    #nerd-fonts.jetbrains-mono
    #nerd-fonts.droid-sans-mono
    #nerd-fonts.noto
    #nerd-fonts.symbols-only
    #nerd-fonts.ubuntu
    #nerd-fonts.fira-code
  ];

  # SECURITY

  security.sudo = {
    enable = true;
    wheelNeedsPassword = true;

    extraConfig = ''
      Defaults rootpw
    '';
  };


  services.gnome.gnome-keyring.enable = true;
  security.pam.services = {
    swaylock = {
      enableGnomeKeyring = true;
    };
  };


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

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of suppoet, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "25.11"; # Did you read the comment?

}

