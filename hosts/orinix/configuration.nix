{pkgs, ...}: {
  systemSettings = {
    neovim.enable = true;
    mango.enable = true;
  };
  environment.systemPackages = [pkgs.git];

  # Nécessaire pour le support de gtk dans desktop
  programs.dconf.enable = true;

  users.users.denis = {
    isNormalUser = true;
    extraGroups = ["wheel" "networkmanager"];
    shell = pkgs.fish;
  };

  networking.networkmanager.enable = true;
}
