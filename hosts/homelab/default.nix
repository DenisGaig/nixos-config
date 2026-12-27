{
  imports = [
    ./hardware-configuration.nix
    ./configuration.nix
    ./freshrss.nix
    ./boot.nix
  ];
  config = {
    home-manager.users.denis = {
      imports = [
        ./home.nix
        ../../modules/user
      ];
    };
  };
}
