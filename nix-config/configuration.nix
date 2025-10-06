# ~/nix-config/configuration.nix
{ config, pkgs, lib, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./modules/default.nix
  ];

  system.stateVersion = "25.05";
}
