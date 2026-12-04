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
      type = lib.types.enum ["librewolf" "firefox"]; # ajouter un autre browser dans la liste si besoin
      default = "firefox";
    };
  };

  #  config = lib.mkIf cfg.enable {
  #    home.packages = [pkgs.${cfg.browser}];
  #  };

  config = lib.mkIf cfg.enable {
    home.packages = lib.mkIf (cfg.browser == "firefox") [
      pkgs.firefox
    ];

    userSettings.librewolf.enable =
      lib.mkDefault (cfg.browser == "librewolf");
  };
  # config = lib.mkIf cfg.enable {
  #   home.packages =
  #     if cfg.browser == "brave"
  #     then [pkgs.brave]
  #     else [pkgs.firefox];
  # };
}
