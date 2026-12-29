{
  imports = [
    ./configuration.nix
    ./boot.nix
    ./disko.nix
  ];
  home-manager.users.denis = {
    imports = [
      ../../modules/user
      ./home.nix
    ];
  };
  networking.hostName = "orinix";
  zramSwap.enable = true;

  hardware.enableRedistributableFirmware = true;

  system.stateVersion = "27.05";
}
