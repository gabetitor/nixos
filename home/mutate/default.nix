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

  home.packages = with pkgs; [
    firefox
    spotify
    discord
    devenv
    anki
    plexamp
    protontricks
    signal-desktop
    fastfetch
    gamemode
    tailscale
    mangohud
    nixd
    zenity # for CLIs
    vscode-fhs
    wine
  ];

  home.stateVersion = "25.11";
}
