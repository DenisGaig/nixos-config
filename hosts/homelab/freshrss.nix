# hosts/homelab/freshrss.nix
{config, ...}: let
  host = "denislab.tail3e17a7.ts.net"; # à vérifier
in {
  services.freshrss = {
    enable = true;
    defaultUser = "denis";
    passwordFile = config.age.secrets.freshrss-password.path;
    virtualHost = host;
    baseUrl = "http://${host}";
    database.type = "sqlite"; # voir ci-dessous
    # api.enable = true;      # si tu veux un client mobile
    # dataDir = "/var/lib/freshrss"; # par defaut ici
  };

  # Joignable uniquement depuis le tailnet
  networking.firewall.interfaces."tailscale0".allowedTCPPorts = [80];

  age.secrets.freshrss-password = {
    file = ../../secrets/freshrss-password.age;
    owner = "freshrss";
  };
}
