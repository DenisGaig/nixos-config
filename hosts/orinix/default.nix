{
  imports = [
    ./configuration.nix
    ./boot.nix
    ./disko.nix
  ];

  networking.hostName = "orinix";
  zramSwap.enable = true;

  hardware.enableRedistributableFirmware = true;

  system.stateVersion = "27.05";
}
