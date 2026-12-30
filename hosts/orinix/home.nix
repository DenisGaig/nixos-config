{...}: {
  userSettings = {
    mango = {
      enable = true;
      mangobar.enable = true;
    };

    dotfiles.enable = true;

    terminal = {
      default = "kitty";
      foot.enable = true;
    };

    shell = {
      enable = true;
      apps.enable = true;
    };

    web = {
      enable = true;
      #browsers = ["qutebrowser"];
      browsers = [];
      defaultBrowser = "brave";
    };

    desktop = {
      enable = true;
      dunst.enable = true;
      packages = ["awww" "grim" "libnotify" "slurp" "rofi" "rofimoji" "wlogout" "wlsunset"];
    };

    development = {
      enable = true;
    };

    git.enable = true;
  };
}
