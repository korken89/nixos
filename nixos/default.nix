# This file (and the global directory) holds config that i use on all hosts
{
  inputs,
  pkgs,
  lib,
  system,
  username,
  overlays,
  ...
}:
{
  imports = [
    inputs.home-manager.nixosModules.home-manager
    {
      home-manager.extraSpecialArgs = {
        inherit inputs system username overlays;
      };
      home-manager.useGlobalPkgs = false;
      home-manager.useUserPackages = true;
      home-manager.users.${username} = import ../home;
    }
    inputs.probe-rs-rules.nixosModules.${system}.default

    ./file-manager.nix
    ./fonts.nix
    ./hardware.nix
    ./keyboard.nix
    ./locale.nix
    ./remote-probe-rs.nix
    ./security.nix
    ./services.nix
    ./shell.nix
    ./sshfs.nix
    ./storage.nix
    ./users.nix
    ./wm.nix

  ]
  ++ lib.optionals (system == "x86_64-linux") [
    # x86_64 only
    ./games.nix
  ];

  environment.systemPackages = with pkgs; [

    # Utilities
    blueman
    keychain
    networkmanagerapplet
    nix-output-monitor
    sshfs
    syncthing

    # Audio utils
    alsa-utils
    pulseaudio

    # WM stuff
    alacritty
    libnotify
    polkit_gnome
    dunst
    swaylock-effects
    awww
    wl-mirror
    brightnessctl
    grim # screenshot functionality
    slurp # screenshot functionality
    wl-clipboard
  ];

  programs.ydotool = {
    enable = true;
    group = "wheel";
  };

  # Wireshark
  programs.wireshark.enable = true;

  # Enable docker
  virtualisation.docker.enable = true;

  # Make sure helix is used for commands
  environment.sessionVariables = {
    VISUAL = lib.mkForce "hx";
    SUDO_EDITOR = lib.mkForce "hx";
    EDITOR = lib.mkForce "hx";
    TERM = lib.mkForce "xterm-256color";
  };

  # Fix /etc/hosts
  environment.etc.hosts.mode = "0644";

  # Networking
  networking.networkmanager.enable = true;

  nixpkgs.config = {
    allowUnfree = true;
    allowUnsupportedSystem = true;
  };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "24.05"; # Did you read the comment?

  nix = {
    gc = {
      automatic = true;
      dates = "daily";
      options = "--delete-older-than 7d";
    };
    optimise.automatic = true;

    settings = {
      # The optimise timer is skipped on battery, so also deduplicate on add
      auto-optimise-store = true;
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      # Builds unfree packages that cache.nixos.org skips, e.g. bambu-studio
      extra-substituters = [ "https://nix-community.cachix.org" ];
      extra-trusted-public-keys = [
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      ];
    };
  };
}
