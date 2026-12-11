{
  config,
  pkgs,
  pkgs-unstable,
  ...
}:
{

  imports = [
    ./programs/hypr/default.nix

    ./programs/direnv.nix
    ./programs/easyeffects/default.nix
    ./programs/git.nix
    ./programs/ghostty.nix
    ./programs/mpv.nix
    ./programs/obsidian.nix
    ./programs/ssh.nix
    ./programs/whipper.nix
    ./programs/zed.nix
  ];

  home.username = "mutate";
  home.homeDirectory = "/home/mutate";
  home.shell.enableBashIntegration = true;

  home.packages = (with pkgs; [
    firefox
    spotify
    discord
    devenv
    eddie
    anki
    plexamp
    qbittorrent
    signal-desktop
    fastfetch
    gamemode
    tailscale
    mangohud
    nixd
    plezy
    zenity # for CLIs
    vscode-fhs
    wine
  ]) ++ (with pkgs-unstable; [
    makemkv
  ]);

  home.stateVersion = "25.11";
}
