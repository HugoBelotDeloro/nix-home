{
  config,
  lib,
  pkgs,
  ...
}:

{
  programs.vscodium = {
    enable = true;
    package = pkgs.vscodium;

    mutableExtensionsDir = true;

    profiles.default.extensions = with pkgs.vscode-extensions; [
      bungcip.better-toml
      eamodio.gitlens
      rust-lang.rust-analyzer
      serayuzgur.crates
      tamasfe.even-better-toml
      usernamehw.errorlens
      vadimcn.vscode-lldb
    ];
  };
}
