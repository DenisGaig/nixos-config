#{pkgs, ...}: {
#  home.packages = with pkgs; [
#    brave
#  ];
#}
{
  pkgs,
  lib,
  config,
  ...
}: let
  cfg = config.userSettings.web;
in {
  options.userSettings.web = {
    enable = lib.mkEnableOption "Install web browser packages";
    browser = lib.mkOption {
      type = lib.types.enum ["firefox"]; # ajouter un autre browser dans la liste si besoin
      default = "firefox";
    };
  };

  config = lib.mkIf cfg.enable {
    home.packages = [pkgs.${cfg.browser}];
  };

  # config = lib.mkIf cfg.enable {
  #   home.packages =
  #     if cfg.browser == "brave"
  #     then [pkgs.brave]
  #     else [pkgs.firefox];
  # };
}
