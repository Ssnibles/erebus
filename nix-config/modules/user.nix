# ~/nix-config/modules/user.nix
{ config, pkgs, lib, ... }:

{
  # Enable fish as system shell (required for PATH)
  programs.fish.enable = true;

  users.users.josh = {
    isNormalUser = true;
    description = "josh";
    extraGroups = [ "wheel" "video" "input" "networkmanager" ];
    shell = pkgs.fish;
  };

  users.defaultUserShell = pkgs.fish;
  environment.shells = [ pkgs.fish ];
}
