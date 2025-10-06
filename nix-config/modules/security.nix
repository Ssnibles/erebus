# modules/security.nix
{ config, pkgs, lib, ... }:

{
  networking.firewall = {
    enable = true;
    allowedTCPPorts = [ ];
    allowedUDPPorts = [ ];
    # Both options removed — defaults are secure
  };

  security.polkit.enable = true;
}
