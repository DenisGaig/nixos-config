{...}: {
  userSettings = {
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

    development = {
      enable = true;
    };

    git.enable = true;
  };
}
