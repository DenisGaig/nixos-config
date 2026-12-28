{
  pkgs,
  lib,
  config,
  inputs,
  ...
}: let
  cfg = config.systemSettings.mango;
in {
  imports = [inputs.mango.nixosModules.mango];

  options.systemSettings.mango.enable =
    lib.mkEnableOption "le compositeur Mango avec tuigreet";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = with pkgs; [foot rofi];

    assertions = [
      {
        assertion = !config.systemSettings.hyprland.enable;
        message = "Activer soit Hyprland, soit Mango (greetd commun).";
      }
    ];

    programs.mango.enable = true;

    services.greetd = {
      enable = true;
      useTextGreeter = true;
      settings.default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd mango";
        user = "greeter";
      };
    };
  };
}
