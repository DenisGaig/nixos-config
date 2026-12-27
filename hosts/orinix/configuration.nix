{pkgs, ...}: {
  systemSettings.neovim.enable = true;

  environment.systemPackages = [ pkgs.git ];

  users.users.denis = {
    isNormalUser = true;
    extraGroups = ["wheel" "networkmanager"];
    shell = pkgs.fish;
  };

  networking.networkmanager.enable = true;
}
