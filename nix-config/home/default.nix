# home/default.nix
{ config, pkgs, ... }:

{
  imports = [
    ./shell.nix
    ./editor.nix
    ./vcs.nix
  ];

  home.username = "josh";
  home.homeDirectory = "/home/josh";
  home.stateVersion = "25.05";
  programs.home-manager.enable = true;

  home.packages = with pkgs; [
    yazi
  ];
}
