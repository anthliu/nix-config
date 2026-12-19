{ pkgs, ... }:

{
  home.packages = with pkgs; [
    fastfetch
    ffmpeg
  ];

  programs.mpv = {
    enable = true;
    config = {
      autofit-larger = "100%x100%";
      loop-file = "inf";
    };
  };
}
