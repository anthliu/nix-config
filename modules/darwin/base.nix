{ lib, pkgs, ... }:

{
  # Yield Nix daemon & /etc/nix/nix.conf management to the Determinate Nix
  # installer, which survives macOS upgrades cleanly. If you use the upstream
  # Nix installer instead, remove this line and configure `nix.settings` here.
  nix.enable = false;

  nixpkgs.config.allowUnfree = true;
  nixpkgs.hostPlatform = "aarch64-darwin";

  # Ensure zsh loads Nix/nix-darwin environment hooks in /etc/zshrc
  programs.zsh.enable = true;

  # Allow Touch ID for sudo in Terminal
  security.pam.services.sudo_local.touchIdAuth = true;

  # --- Essential System Packages ---
  # Mirrors modules/nixos/base.nix for consistent CLI baselines
  environment.systemPackages = with pkgs; [
    vim
    wget
    git
    curl
    tmux
    gnumake
  ];

  environment.variables.EDITOR = "vim";

  fonts.packages = [
    pkgs.nerd-fonts.fira-code
  ];

  # Keep Homebrew available in PATH for all shells without shadowing Nix tools
  environment.systemPath = lib.mkAfter [
    "/opt/homebrew/bin"
    "/opt/homebrew/sbin"
  ];

  # --- Minimal macOS Defaults ---
  system.defaults = {
    finder = {
      AppleShowAllExtensions = true;
      FXPreferredViewStyle = "clmv"; # Column view
      ShowPathbar = true;
    };

    NSGlobalDomain = {
      AppleShowAllExtensions = true;
      InitialKeyRepeat = 15;
      KeyRepeat = 2;
      NSAutomaticCapitalizationEnabled = false;
      NSAutomaticDashSubstitutionEnabled = false;
      NSAutomaticPeriodSubstitutionEnabled = false;
      NSAutomaticQuoteSubstitutionEnabled = false;
      NSAutomaticSpellingCorrectionEnabled = false;
    };

    dock = {
      autohide = true;
      show-recents = false;
    };
  };
}
