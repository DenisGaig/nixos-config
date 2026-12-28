{...}: {
  # Configuration du réseau
  networking = {
    networkmanager.enable = true;

    useDHCP = false;

    # Firewall
    firewall.trustedInterfaces = ["tailscale0"];
    # Optionnel mais recommandé si tu veux SSH via Tailscale identity plus tard :
    firewall.checkReversePath = "loose";

    # Configure network proxy if necessary
    # proxy.default = "http://user:password@proxy:port/";
    # proxy.noProxy = "127.0.0.1,localhost,internal.domain";
  };

  # Enable Tailscale
  services.tailscale.enable = true;
}
