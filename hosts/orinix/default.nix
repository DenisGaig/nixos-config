{
  imports = [
    ./configuration.nix
    ./boot.nix
    ./disko.nix
  ];

  networking.hostName = "orinix";
  zramSwap.enable = true;

  system.stateVersion = "27.05";
}
