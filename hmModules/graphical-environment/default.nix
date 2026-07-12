let
  firefox = import ./firefox.nix;
  gtk = import ./gtk.nix;
  kitty = import ./kitty.nix;
  pointerCursor = import ./pointer-cursor.nix;
  rofi = import ./rofi.nix;

  module =
    { pkgs, ... }:
    {

      imports = [
        firefox
        gtk
        kitty
        pointerCursor
      ];

      fonts.fontconfig.enable = true;

      services.hyprpolkitagent.enable = true;

      services.flameshot.enable = true;
      services.flameshot.settings.General = {
        useGrimAdapter = true;
        disabledGrimWarning = true;
        showStartupLaunchMessage = false;
      };

      xdg.mimeApps = {
        #enable = true;

        defaultApplications = {
          "image/jpeg" = "gwenview.desktop";
          "image/png" = "gwenview.desktop";
        };
      };

      home.packages = with pkgs; [
        keepassxc
        pcmanfm
        pavucontrol
        gparted
        lxappearance
        fontpreview

        kdePackages.gwenview

        grim # For flameshot on Wayland
      ];
    };
in
{
  inherit
    firefox
    gtk
    kitty
    module
    pointerCursor
    ;
}
