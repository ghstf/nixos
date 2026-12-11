{ pkgs, proton-cli, ... }:

{
  home.packages = with pkgs; [
    # Shell
    ghostty
    starship

    # Development
    codex
    crush
    delta
    devenv
    gcc
    gh
    git
    gnumake
    jujutsu
    lazygit
    mise
    neovim
    nodejs
    python3
    radicle-node
    tokei
    tree-sitter

    # Utilities
    bat
    bottom
    eza
    fd
    fzf
    gnupg
    ripgrep
    unzip
    zoxide

    # Wayland
    fuzzel
    grim
    rofimoji
    rose-pine-cursor
    rose-pine-hyprcursor
    wl-clipboard

    # Applications
    chatgpt
    discord
    mpv
    mudlet
    obsidian
    rainfrog
    zathura

    proton-cli.packages.${pkgs.system}.default

    (pkgs.callPackage ./packages/settings-tui.nix {})
  ];
}
