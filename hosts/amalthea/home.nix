{ ... }:

{
  imports = [
    ../../modules/home-manager/profiles/core.nix
    ../../modules/home-manager/profiles/dev.nix
    ../../modules/home-manager/features/alacritty.nix
    ../../modules/home-manager/features/local-ai.nix
    ../../modules/home-manager/features/media.nix
  ];

  home.stateVersion = "26.11";
}
