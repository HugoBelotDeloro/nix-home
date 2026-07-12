{ flake-inputs, pkgs, ... }:

{
  services.displayManager.ly.enable = true;
  services.displayManager.ly.settings = {
    animation = "dur_file";
    dur_file_path = "${flake-inputs.self.resources}/blackhole-smooth-240x67.dur";
    full_color = true;
    animation_frame_delay = 50;
    bigclock = "en";
    battery_id = "BAT1";
  };
}
