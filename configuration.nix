# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, pkgs, ... }:

{
  # Version used for install NixOS
  system.stateVersion = "26.11";

  # Use unfree packages
  nixpkgs.config.allowUnfree = true;

  # Experimental features
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Boot loader
  boot.loader.limine = {
    enable = true;
    efiSupport = true;
  };
  boot.loader.efi.canTouchEfiVariables = true;

  # Enable networking
  networking.networkmanager.enable = true;

  # Name servers
  networking.nameservers = [ "1.1.1.1" "8.8.8.8" ];

  # Display manager
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
    autoNumlock = true;
    extraPackages = [ pkgs.kdePackages.qt5compat ];
    theme = "${pkgs.where-is-my-sddm-theme}/share/sddm/themes/where_is_my_sddm_theme";
  };

  # Window manager
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
    withUWSM = true;
  };

  # Input method
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5 = {
      waylandFrontend = true;
      addons = [ pkgs.fcitx5-skk ];
    };
  };

  # Fonts
  fonts = {
    fontDir.enable = true;
    packages = with pkgs; [
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-cjk-serif
      noto-fonts-color-emoji
      noto-fonts-monochrome-emoji
      hackgen-font
      hackgen-nf-font
    ];
    fontconfig = {
      enable = true;
      defaultFonts = {
        sansSerif = [ "Noto Sans CJK JP" "Noto Color Emoji" ];
        serif = [ "Noto Serif CJK JP" "Noto Color Emoji" ];
        monospace = [ "HackGen Console NF" ];
        emoji = [ "Noto Color Emoji" ];
      };
    };
  };

  # Sound
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # Printer
  services.printing.enable = true;

  # USB
  services.udisks2.enable = true;

  # Time zone
  time.timeZone = "Asia/Tokyo";

  # Select internationalisation properties.
  i18n.defaultLocale = "ja_JP.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "ja_JP.UTF-8";
    LC_IDENTIFICATION = "ja_JP.UTF-8";
    LC_MEASUREMENT = "ja_JP.UTF-8";
    LC_MONETARY = "ja_JP.UTF-8";
    LC_NAME = "ja_JP.UTF-8";
    LC_NUMERIC = "ja_JP.UTF-8";
    LC_PAPER = "ja_JP.UTF-8";
    LC_TELEPHONE = "ja_JP.UTF-8";
    LC_TIME = "ja_JP.UTF-8";
  };

  # Keymaps
  services.keyd = {
    enable = true;
    keyboards.default = {
      ids = [ "*" ];
      settings.main.capslock = "layer(control)";
    };
  };
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Users
  users.users."kei" = {
    isNormalUser = true;
    description = "YAMAMOTO Kei";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
      xdg-user-dirs
      stow
      wget
      curl
      unzip
      pandoc
      texliveFull
      udiskie
      alacritty
      fuzzel
      nyxt
      vivaldi
      calibre
      kdePackages.okular
      kdePackages.audex
      flac
      kdePackages.elisa
      kdePackages.k3b
      vlc
    ];
  };

  # System packages
  environment.systemPackages = with pkgs; [
  ];

  # Git
  programs.git.enable = true;

  # Direnv
  programs.direnv.enable = true;

  # Emacs
  services.emacs = {
    install = true;
    defaultEditor = true;
    package = pkgs.emacs-pgtk;
  };

  # Firefox
  programs.firefox = {
    enable = true;
    languagePacks = [ "ja" ];
  };

  # Steam
  programs.steam = {
    enable = true;
    extest.enable = true;
  };

}
