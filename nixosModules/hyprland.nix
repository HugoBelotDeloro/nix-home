{ flake-inputs, pkgs, ... }:

{
  programs.hyprland = {
    enable = true;
    withUWSM  = true;
  };

  environment.sessionVariables.NIXOS_OZONE_WL = "1";
  environment.systemPackages = with pkgs; [
    hyprshutdown
    hyprpolkitagent
    hyprsunset
    hyprsysteminfo
    hyprsysteminfo
    hypridle
    hyprlauncher
    hyprpaper
    hyprcursor
    flake-inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default

    playerctl
  ];
}
