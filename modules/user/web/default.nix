{
  pkgs,
  lib,
  config,
  ...
}: let
  cfg = config.userSettings.web;
  noms = ["librewolf" "firefox" "brave" "qutebrowser"];
  desktop = {
    librewolf = "librewolf.desktop";
    firefox = "firefox.desktop";
    brave = "brave-browser.desktop";
    qutebrowser = "org.qutebrowser.qutebrowser.desktop";
  };
  # le navigateur par défaut est toujours installé
  tous =
    lib.unique
    (cfg.browsers ++ lib.optional (cfg.defaultBrowser != null) cfg.defaultBrowser);
in {
  options.userSettings.web = {
    enable = lib.mkEnableOption "les navigateurs web";
    browsers = lib.mkOption {
      type = lib.types.listOf (lib.types.enum noms);
      default = ["firefox"];
    };
    defaultBrowser = lib.mkOption {
      type = lib.types.nullOr (lib.types.enum noms);
      default = null;
    };
  };

  config = lib.mkIf cfg.enable (lib.mkMerge [
    {
      home.packages =
        map (n: pkgs.${n}) (lib.filter (n: n != "librewolf") tous);
      userSettings.librewolf.enable = lib.mkDefault (lib.elem "librewolf" tous);
    }
    (lib.mkIf (cfg.defaultBrowser != null) {
      home.sessionVariables.BROWSER = cfg.defaultBrowser;
      xdg.mimeApps.defaultApplications =
        lib.genAttrs
        ["text/html" "x-scheme-handler/http" "x-scheme-handler/https"]
        (_: desktop.${cfg.defaultBrowser});
    })
  ]);
}
#{
#  pkgs,
#  lib,
#  config,
#  ...
#}: let
#  cfg = config.userSettings.web;
#in {
#  options.userSettings.web = {
#    enable = lib.mkEnableOption "Install web browser packages";
#    browser = lib.mkOption {
#      type = lib.types.enum ["librewolf" "firefox"]; # ajouter un autre browser dans la liste si besoin
#      default = "firefox";
#    };
#  };
#
#  config = lib.mkIf cfg.enable {
#    home.packages = lib.mkIf (cfg.browser == "firefox") [
#      pkgs.firefox
#    ];
#
#    userSettings.librewolf.enable =
#      lib.mkDefault (cfg.browser == "librewolf");
#  };
#}
