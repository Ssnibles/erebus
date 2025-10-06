# modules/default.nix
{ config, pkgs, lib, ... }:

{
  imports = [
    ./base.nix
    ./user.nix
    ./desktop.nix
    ./security.nix
    ./services.nix
  ];
}
