# nixos-config/hosts/default.nix
{ config, pkgs, ... }:
{
  imports = [
    ./hardware-configuration.nix
  ];

  # Only system stuff here
  networking.hostName = "nixos";
  time.timeZone = "Pacific/Auckland";

  # Home Manager as a NixOS module
  home-manager.users.josh = import ../home/default.nix;

  system.stateVersion = "25.05";
}
