{...}: {
  networking = {
    bridges.br0.interfaces = ["enp0s31f6"];

    interfaces.br0 = {
      useDHCP = true;
      # MAC fixée pour qu'elle reste stable quand une VM est ajoutée ou retirée
      macAddress = "50:9a:4c:19:8d:5e";
    };
  };
}
