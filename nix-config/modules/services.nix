# nixos-config/modules/services.nix
{ config, pkgs, lib, ... }:

{
  # Auto-update via systemd timer (daily)
  systemd.services.nixos-auto-update = {
    description = "Auto-update NixOS from flake";
    script = ''
      set -euo pipefail
      nixos-rebuild switch --flake /etc/nixos#nixos
    '';
    serviceConfig = {
      Type = "oneshot";
      User = "root";
      Environment = [ "PATH=${pkgs.lib.makeBinPath [ pkgs.nix ]}" ];
    };
  };

  systemd.timers.nixos-auto-update = {
    description = "Daily timer for NixOS auto-update";
    wantedBy = [ "timers.target" ];
    timerConfig = {
      OnCalendar = "daily";
      Persistent = true;
    };
  };
}
