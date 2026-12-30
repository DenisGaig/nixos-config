{
  config,
  lib,
  inputs,
  ...
}: let
  cfg = config.userSettings.mango.mangobar;
in {
  imports = [inputs.mangobar.homeManagerModules.default];

  options.userSettings.mango.mangobar = {
    enable = lib.mkEnableOption "Enable mangobar";
  };

  config = lib.mkIf cfg.enable {
    services.mangobar = {
      enable = true;
      systemdTarget = "mango-session.target"; # à vérifier, voir plus bas
      settings = {
        modules-left = ["workspaces" "layout" "tray"];
        modules-center = ["clock#time"];
        modules-right = ["pulseaudio" "network" "battery#BAT1" "cpu" "memory" "custom/power"];

        "battery#BAT1" = {
          format = "{icon} {percent}%";
          hide-on-ac = true;
        };

        "custom/power" = {
          format = "󰐥";
          on-click = "wlogout";
        };

        "network" = {
          "format" = "{icon} {ifname}";
          "format-wifi" = "{signal} {ssid}";
          "format-disconnected" = "{icon}";
          "icon-wifi" = "󰖩";
          "icon-ethernet" = "󰈀";
          "icon-disconnected" = "󰖪";
          "signal-icons" = ["󰤯" "󰤟" "󰤢" "󰤥" "󰤨"];
          "format-alt" = "↓{down} ↑{up}";
        };

        "pulseaudio" = {
          "format" = "{icon} {volume}% {bt}";
          "format-muted" = " {volume}% {bt}";
          "icons" = ["" "" "" "" "" "" "" ""];
          "icon-bluetooth" = "󰂯";
          "scroll-step" = 5;
          "max-volume" = 150;
        };
      };
    };

    xdg.configFile."mangobar/style.css".source = ./style.css;
  };
}
