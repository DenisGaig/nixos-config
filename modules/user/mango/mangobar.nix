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
        modules-left = ["workspaces" "layout" "window"];
        modules-right = ["cpu" "memory" "clock#time"];
      };
    };

    xdg.configFile."mangobar/style.css".source = ./style.css;
  };
}
