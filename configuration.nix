{ modulesPath, ... }: {
  system.stateVersion = "25.11";
  imports = [
    (modulesPath + "/profiles/qemu-guest.nix")
  ];

  boot.loader.grub = {
    efiSupport = true;
    efiInstallAsRemovable = true;
  };

  disko.devices.disk.disk1.device = "/dev/vda";

  services.openssh.enable = true;

  users.users.root.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJ8Y62lhdSF/5YKRJjgZCYW7LwWTwzxaVw5v/5qWiuoG sakti@Saktis-MBP"
  ];
}
