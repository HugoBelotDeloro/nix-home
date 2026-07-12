{
  config,
  pkgs,
  username,
  hostname,
  flake-inputs,
  ...
}:

{
  imports = [
    ./containers
    ./hardware-configuration.nix
    ./network.nix
    ./syncthing.nix
    ./virtualisation.nix
    ./gpu.nix
    ./iommu.nix
    ./vfio.nix
    ./egpu.nix
    ./homelab.nix
    flake-inputs.nixos-hardware.nixosModules.framework-12th-gen-intel
    flake-inputs.self.nixosModules.display-manager
    flake-inputs.self.nixosModules.niri
    flake-inputs.self.nixosModules.hyprland
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };
  nixpkgs.config.allowUnfree = true;


  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 10;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.efi.efiSysMountPoint = "/boot/efi";

  time.timeZone = "Europe/Paris";
  i18n.defaultLocale = "fr_FR.UTF-8";
  console.keyMap = "fr";

  services.printing.enable = true;

  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  boot.binfmt.emulatedSystems = [ "aarch64-linux" ];

  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;

  services.fwupd.enable = true;
  services.fwupd.extraRemotes = [ "lvfs-testing" ];

  services.fprintd.enable = true;

  services.hardware.bolt.enable = true;
  services.upower.enable = true;

  programs.fish.enable = true;

  users.users.${username} = {
    isNormalUser = true;
    description = "Hugo Belot-Deloro";
    extraGroups = [
      "networkmanager"
      "wheel"
      "docker"
      "video"
      "wireshark"
    ];
    shell = pkgs.fish;
  };

  environment.systemPackages = with pkgs; [
    vim
    wget
    firefox
    git
  ];

  environment.localBinInPath = true;

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };

  # KDE Connect
  networking.firewall = rec {
    allowedTCPPortRanges = [ { from = 1714; to = 1764; } ];
    allowedUDPPortRanges = allowedTCPPortRanges;
  };

  programs.ssh = {
    startAgent = false;
    knownHosts = flake-inputs.self.data.sshHosts;
  };

  programs.wireshark.enable = true;

  virtualisation.docker = {
    enable = true;
    autoPrune = {
      enable = true;
      dates = "weekly";
      # flags = [ "--all" "--volumes" ];
    };
  };

  hardware.keyboard.qmk.enable = true;
  services.udev.packages = [ pkgs.via ];

  system.stateVersion = "22.05"; # Did you read the comment?

}
