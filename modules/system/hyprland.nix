{
  pkgs,
  lib,
  config,
  ...
}: let
  cfg = config.systemSettings.hyprland;
in {
  options.systemSettings.hyprland = {
    enable = lib.mkEnableOption "Install hyprland";
  };

  config = lib.mkIf cfg.enable {
    # Hyrpland settings
    programs.hyprland = {
      enable = true;
      xwayland.enable = true;
    };

    # Restreint les logs de boot à 3 (info) = évite l'affichage dans tuigreet
    systemd.services.libvirt-guests.serviceConfig.StandardOutput = "journal";

    # Lancement auto de Hyprland au démarrage avec TUIgreet
    services.greetd = {
      enable = true;
      useTextGreeter = true;
      settings = {
        default_session = {
          command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd ${config.programs.hyprland.package}/bin/start-hyprland";
          user = "greeter";
        };
      };
    };

    # Enable the X11 windowing system.
    # services.xserver.enable = true;

    # Configure keymap in X11 avec remplace de la touche caps par la touche escape
    services.xserver.xkb = {
      layout = "fr";
      #options = "caps:escape";
    };

    # services.xserver.xkb.options = "eurosign:e,caps:escape";
  };
}
