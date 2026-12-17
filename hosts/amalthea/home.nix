{ ... }:

{
  imports = [
    ../../modules/home-manager/profiles/core.nix
    ../../modules/home-manager/profiles/dev.nix
    ../../modules/home-manager/features/alacritty.nix
  ];

  programs.zsh = {
    enable = true;
    enableCompletion = true;
  };

  home.stateVersion = "26.11";
}
