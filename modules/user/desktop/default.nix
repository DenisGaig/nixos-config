{
  pkgs,
  lib,
  config,
  ...
}: let
  cfg = config.userSettings.desktop;
  noms = [
    "grimblast"
    "grim"
    "slurp"
    "hyprpaper"
    "hyprpicker"
    "rofi"
    "rofimoji"
    "thunar"
    "waybar"
    "wlogout"
    "wlsunset"
  ];
in {
  options.userSettings.desktop = {
    enable = lib.mkEnableOption "Install desktop packages";
    packages = lib.mkOption {
      type = lib.types.listOf (lib.types.enum noms);
      # par défaut : ta liste actuelle, donc rien ne change ailleurs pour denislab
      default = [
        "grimblast"
        "hyprpaper"
        "hyprpicker"
        "rofi"
        "rofimoji"
        "thunar"
        "waybar"
        "wlogout"
        "wlsunset"
      ];
      description = "Outils de bureau à installer";
    };
  };

  config = lib.mkIf cfg.enable {
    home.packages = map (n: pkgs.${n}) cfg.packages;

    # gtk et les deux services de notification : inchangés
    gtk = {
      enable = true;

      #theme = {
      #  name = "Adwaita";
      #  package = pkgs.gnome-themes-extra;
      #};

      theme = {
        name = "Dracula";
        package = pkgs.dracula-theme;
      };

      iconTheme = {
        name = "Dracula";
        package = pkgs.dracula-icon-theme;
      };

      cursorTheme = {
        name = "Capitaine Cursors";
        package = pkgs.capitaine-cursors;
      };
    };

    # Gestion des services de notification situés dans ./services/
    userSettings.flakeReminder.enable = lib.mkDefault true;
    userSettings.nixGarbageNotification.enable = lib.mkDefault true;
  };
}
