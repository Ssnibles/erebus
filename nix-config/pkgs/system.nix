# ~/nix-config/pkgs/system.nix
{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Core tools
    curl wget git htop xdg-user-dirs

    # Shell
    fish

    # Editor
    neovim
    yazi

    # Desktop
    brightnessctl cliphist grim slurp swww wl-clipboard libnotify
    pavucontrol playerctl rofi-wayland swaynotificationcenter ghostty
    xfce.thunar xfce.thunar-volman
    networkmanagerapplet
    firefox

    # Fonts
    font-awesome
    nerd-fonts.fira-code
    nerd-fonts.jetbrains-mono
    noto-fonts noto-fonts-cjk-sans noto-fonts-emoji

    # Critical: Chezmoi
    chezmoi
  ];
}
