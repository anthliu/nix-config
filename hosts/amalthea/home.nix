{ ... }:

{
  imports = [
    ../../modules/home-manager/profiles/core.nix
    ../../modules/home-manager/profiles/dev.nix
    ../../modules/home-manager/features/alacritty.nix
    ../../modules/home-manager/features/local-ai.nix
    ../../modules/home-manager/features/media.nix
  ];

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
  };

  home.stateVersion = "26.11";
}
