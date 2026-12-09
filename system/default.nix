{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./networking.nix
    ./packages.nix
  ];

  # ── System ─────────────────────────────────────────────

  system.stateVersion = "26.05";

  nix = {
    settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
  };

  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.permittedInsecurePackages = [ "radicle-node-1.10.3" ];

  time.timeZone = "America/Chicago";
  i18n.defaultLocale = "en_US.UTF-8";

  # ── Boot ───────────────────────────────────────────────

  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
  };

  # ── User ───────────────────────────────────────────────

  users.users.dani = {
    isNormalUser = true;
    description = "dani";
    extraGroups = [ "networkmanager" "wheel" ];
    shell = pkgs.fish;
  };

  # ── Desktop ────────────────────────────────────────────

  programs = {
    ssh.startAgent = true;

    hyprland = {
      enable = true;
      withUWSM = true;
    };

    nix-ld = {
      enable = true;
      libraries = [ pkgs.ncurses ];
    };

    direnv.enable = true;
    firefox.enable = true;
    fish.enable = true;
  };

  services.flatpak.enable = true;
  services.xserver.xkb.layout = "us";
}
