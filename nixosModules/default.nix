{
  display-manager = import ./display-manager.nix;
  dnscrypt-proxy2 = import ./dnscrypt-proxy2.nix;
  hyprland = import ./hyprland.nix;
  minecraft-unit = import ./minecraft-unit.nix;
  niri = import ./niri.nix;
  openssh = import ./openssh.nix;
  syncthing = import ./syncthing.nix;
  virtualisation = import ./virtualisation;
  vm = import ./vm.nix;
}
