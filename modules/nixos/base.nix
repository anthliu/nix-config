{ pkgs, lib, ... }:

{
  # --- Core Nix Settings ---
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  nix.settings.auto-optimise-store = true;

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

  nixpkgs.config.allowUnfree = true;

  # --- Locale & Time ---
  time.timeZone = lib.mkDefault "America/Los_Angeles";
  i18n.defaultLocale = lib.mkDefault "en_US.UTF-8";
  console = {
    font = lib.mkDefault "Lat2-Terminus16";
    keyMap = lib.mkDefault "us";
  };

  # --- Fonts ---
  fonts.packages = with pkgs; [
    noto-fonts
    roboto
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    noto-fonts-color-emoji
  ];

  # --- Shell ---
  # Keep system completion paths (/share/zsh & nix-zsh-completions) linked,
  # while leaving compinit to Home Manager so it only runs once per shell.
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    enableGlobalCompInit = false;
    enableBashCompletion = false;
    # Starship manages the prompt via Home Manager; skip NixOS's default suse prompt.
    promptInit = "";
  };

  # --- Essential Packages ---
  # Every machine you own should have these
  environment.systemPackages = with pkgs; [
    vim
    wget
    git
    curl
    tmux
    openssl
    gnumake
  ];

  environment.variables.EDITOR = "vim";
}
