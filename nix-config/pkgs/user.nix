# pkgs/user.nix
{ config, pkgs, ... }:

{
  home.username = "josh";
  home.homeDirectory = "/home/josh";
  home.stateVersion = "25.05";
  programs.home-manager.enable = true;

  # ONLY packages - no dotfile config!
  home.packages = with pkgs; [
    yazi
    neovim
    chezmoi  # ← critical: install chezmoi
  ];
}
