{ flake-inputs, pkgs, ... }:

let
  sddm-astronaut-custom = pkgs.sddm-astronaut.override {
      embeddedTheme = "black_hole";
      themeConfig = {
        FormPosition = "left";
        PartialBlur = "true";
        ScreenPadding = "0";
        Background = "${flake-inputs.self.resources}/wallpapers/Citlali.png";
      };
  };
in {
  services.displayManager.sddm = {
    enable = false;
    package = pkgs.lib.mkForce pkgs.kdePackages.sddm;
    wayland.enable = false;
    theme = "sddm-astronaut-theme";
    extraPackages = [ sddm-astronaut-custom ];
  };

  services.displayManager.ly.enable = true;
  services.displayManager.ly.settings = {
    animation = "dur_file";
    dur_file_path = "${flake-inputs.self.resources}/blackhole-smooth-240x67.dur";
    full_color = true;
    animation_frame_delay = 50;
    bigclock = "en";
    battery_id = "BAT1";
  };

  environment.systemPackages = [ sddm-astronaut-custom ];
}
