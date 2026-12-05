let
  ci-microvm = "age1p8ehqgacgmkn4e85y3awa44w8mrze88328v69ltxxrrjtsn4ascsd8rvzd";
  denislab = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIIS00bhlp3NMFUMx8SsmRZCQQxxwIpXBVVzKL+ICBqSB root@nixos-denis";
in {
  "forgejo-runner-token.age".publicKeys = [ci-microvm];
  "freshrss-password.age".publicKeys = [denislab];
}
