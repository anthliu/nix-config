{ lib, pkgs, ... }:

{
  programs.alacritty = {
    enable = true;
    settings = {
      font.normal.family = lib.mkDefault "FiraCode Nerd Font Mono";
      window.decorations = lib.mkIf pkgs.stdenv.hostPlatform.isLinux (lib.mkDefault "none");
    };
  };
}
