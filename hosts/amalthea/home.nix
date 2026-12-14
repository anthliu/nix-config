{ pkgs, ... }:

{
  imports = [
    ../../modules/home-manager/profiles/core.nix
    # Uncomment when you want the full dev/AI/LaTeX toolchain on macOS:
    # ../../modules/home-manager/profiles/dev.nix
  ];

  programs.zsh = {
    enable = true;
    enableCompletion = true;
  };

  # Minimal extra user tools beyond profiles/core.nix
  home.packages = with pkgs; [
    uv
  ];

  home.stateVersion = "26.11";
}
