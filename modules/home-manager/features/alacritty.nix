{ lib, pkgs, ... }:

{
  programs.alacritty = {
    enable = true;
    settings = {
      font.normal.family = lib.mkDefault "FiraCode Nerd Font Mono";
      window = {
        decorations = lib.mkIf pkgs.stdenv.hostPlatform.isLinux (lib.mkDefault "none");
        option_as_alt = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin (lib.mkDefault "OnlyLeft");
      };
    };
  };
}
