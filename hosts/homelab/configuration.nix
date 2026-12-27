{
  pkgs,
  self,
  ...
}: {
  config = {
    # Déplacés de modules/system/networking/default.nix suite à la création de l'host orinix. Chaque host a sa propre version et son propre hostname
    system.stateVersion = "26.05"; # Did you read the comment?
    networking.hostName = "denislab";

    systemSettings = {
      hyprland.enable = true;

      neovim.enable = true;

      ssh.enable = true;
      syncthing.enable = true;

      virtualization = {
        virtualMachines.enable = true;
      };
    };

    microvm.vms.ci-microvm = {
      flake = self;
      autostart = true;
    };

    users.users.denis = {
      isNormalUser = true;
      extraGroups = ["wheel"];
      packages = with pkgs; [
        tree
      ];
      shell = pkgs.fish;
    };
  };
}
