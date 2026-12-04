{
  lib,
  config,
  ...
}: let
  cfg = config.userSettings.librewolf;
in {
  options.userSettings.librewolf = {
    enable = lib.mkEnableOption "Install and configure LibreWolf";
  };

  config = lib.mkIf cfg.enable {
    programs.librewolf = {
      enable = true;

      languagePacks = ["fr"];

      settings = {
        # Fingerprinting protection
        "privacy.resistFingerprinting" = false;
        "privacy.fingerprintingProtection" = true;
        "privacy.fingerprintingProtection.overrides" = "+AllTargets,-CSSPrefersColorScheme";

        # Dark mode
        "layout.css.prefers-color-scheme.content-override" = 0;
      };
    };
  };
}
