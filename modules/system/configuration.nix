{pkgs, ...}: {
  # Enable CUPS to print documents.
  # services.printing.enable = true;

  # Enable touchpad support (enabled default in most desktopManager).
  # services.libinput.enable = true;

  environment.systemPackages = with pkgs; [
    cliphist
    dysk
    lm_sensors
    tealdeer
  ];

  # Remap les touches du clavier
  services.keyd = {
    enable = true;
    keyboards = {
      default = {
        ids = ["*"];
        settings = {
          main = {
            capslock = "overload(control, esc)";
            tab = "overload(altgr, tab)";
          };
          shift = {
            space = "backspace";
          };
        };
      };
    };
  };

  # Define the zram Swap (50% for 8G on 16G)
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50;
  };
}
