{
  config,
  lib,
  ...
}: let
  cfg = config.userSettings.dotfiles;
  link = dossier:
    config.lib.file.mkOutOfStoreSymlink
    "${config.home.homeDirectory}/.dotfiles/${dossier}";
in {
  options.userSettings.dotfiles.enable =
    lib.mkEnableOption "les liens vers ~/.dotfiles";

  config = lib.mkIf cfg.enable {
    xdg.configFile = {
      #"mango".source = link "mango";
      "nvim".source = link "nvim";
      "rofi".source = link "rofi";
    };
  };
}
