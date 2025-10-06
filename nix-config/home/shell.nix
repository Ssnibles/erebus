# home/shell.nix
{ config, pkgs, ... }:

{
  programs.fish = {
    enable = true;
    shellAliases = {
      rb = "sudo nixos-rebuild switch --flake /etc/nixos#nixos";
    };
    functions.rebuild = ''
      function rebuild --description "Rebuild NixOS from .#nixos"
        sudo nixos-rebuild switch --flake /etc/nixos#nixos
      end
    '';
  };
}
