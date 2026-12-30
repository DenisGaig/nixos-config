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
        modules-left = ["workspaces" "layout"];
        modules-center = ["clock#time"];
        modules-right = ["network" "battery#BAT1" "cpu" "memory" "custom/power"];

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
      };
    };

    xdg.configFile."mangobar/style.css".source = ./style.css;
  };
}
