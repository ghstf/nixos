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
    jujutsu
    lazygit
    mise
    neovim
    radicle-node
    tokei
    tree-sitter
    zola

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
    mpv
    mudlet
    obsidian
    rainfrog
    typst
    zathura

    proton-cli.packages.${pkgs.system}.default

    (pkgs.callPackage ./packages/settings-tui.nix {})
  ];
}
