{pkgs, ...}: {
  systemSettings.neovim.enable = true;

  users.users.denis = {
    isNormalUser = true;
    extraGroups = ["wheel" "networkmanager"];
    shell = pkgs.fish;
  };

  networking.networkmanager.enable = true;
}
