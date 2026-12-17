{ pkgs, ... }:

{
  imports = [
    ../features/alacritty.nix
  ];

  programs.foot = {
    enable = true;
    settings.csd = {
      preferred = "none";
      size = 0;
    };
  };

  home.packages = with pkgs; [
    fastfetch
    ffmpeg
    google-chrome
    lmstudio
    shotcut
    stremio-linux-shell
    vesktop
    vlc
  ];

  programs.mpv = {
    enable = true;
    config = {
      autofit-larger = "100%x100%";
      loop-file = "inf";
    };
  };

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
