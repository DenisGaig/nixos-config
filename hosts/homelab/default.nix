{
  imports = [
    ./hardware-configuration.nix
    ./configuration.nix
    ./freshrss.nix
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
