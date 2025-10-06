# modules/chezmoi.nix
{ config, pkgs, lib, ... }:

{
  systemd.user.services.chezmoi-apply = {
    description = "Apply Chezmoi dotfiles";
    after = [ "graphical-session.target" ];
    wantedBy = [ "default.target" ];
    serviceConfig.Type = "oneshot";
    script = ''
      # Wait for home directory to be ready
      sleep 2
      ${pkgs.chezmoi}/bin/chezmoi apply --source=/home/josh/.dotfiles --verbose
    '';
    serviceConfig.RemainAfterExit = true;
  };
}
