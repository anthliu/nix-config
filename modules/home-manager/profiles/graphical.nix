{ pkgs, ... }:

{
  imports = [
    ../features/alacritty.nix
    ../features/media.nix
  ];

  programs.foot = {
    enable = true;
    settings.csd = {
      preferred = "none";
      size = 0;
    };
  };

  home.packages = with pkgs; [
    google-chrome
    lmstudio
    shotcut
    stremio-linux-shell
    vesktop
    vlc
  ];

  programs.firefox = {
    enable = true;
    configPath = ".mozilla/firefox";
    profiles.default = {
      id = 0;
      isDefault = true;
    };
  };

  gtk.enable = true;
}
