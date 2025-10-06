# nixos-config/modules/desktop.nix
{ config, pkgs, lib, ... }:

{
  # Networking
  networking.networkmanager.enable = true;
  networking.wireless.enable = false;

  # No X11
  services.xserver.enable = false;
  services.xserver.xkb.layout = "nz";

  # Audio
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
    wireplumber.enable = true;
  };

  # Display manager
  services.greetd = {
    enable = true;
    settings.default_session = {
      command = "${pkgs.greetd.tuigreet}/bin/tuigreet --time --remember --remember-session --cmd ${pkgs.hyprland}/bin/Hyprland";
      user = "greeter";
    };
  };

  # Hyprland
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };

  # Portals
  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-hyprland
      xdg-desktop-portal-gtk
    ];
    config.common.default = [ "hyprland" "gtk" ];
  };

  # User services (started via graphical-session.target)
  systemd.user.services.swaync = {
    description = "Sway Notification Center";
    wantedBy = [ "graphical-session.target" ];
    serviceConfig.ExecStart = "${pkgs.swaynotificationcenter}/bin/swaync";
  };

  systemd.user.services.polkit-gnome-authentication-agent = {
    description = "Polkit GNOME Authentication Agent";
    wantedBy = [ "graphical-session.target" ];
    serviceConfig.ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
  };

  # System packages (desktop tools, browsers, fonts, etc.)
  environment.systemPackages = with pkgs; [
    # Core
    curl wget htop xdg-user-dirs

    # Wayland utils
    brightnessctl cliphist grim slurp swww wl-clipboard libnotify
    pavucontrol playerctl rofi-wayland swaynotificationcenter ghostty

    # File manager
    xfce.thunar xfce.thunar-volman

    # Network
    networkmanagerapplet

    # Browser
    firefox

    # Fonts
    font-awesome
    nerd-fonts.fira-code
    nerd-fonts.jetbrains-mono
    noto-fonts noto-fonts-cjk-sans noto-fonts-emoji
  ];
}
