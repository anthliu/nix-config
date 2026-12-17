{ inputs, ... }:

{
  imports = [
    ../../modules/darwin/base.nix
    ../../modules/darwin/users/anthliu.nix
  ];

  # --- Machine Specifics ---
  networking.hostName = "amalthea";
  networking.localHostName = "amalthea";
  networking.computerName = "amalthea";

  home-manager.users.anthliu = import ./home.nix;

  # --- Declarative Homebrew (GUI Casks Only) ---
  # Keep CLI tools in Nix/Home Manager; use Homebrew strictly for native macOS
  # .app bundles. `cleanup = "zap"` removes any cask/formula not declared here.
  homebrew = {
    enable = true;
    onActivation = {
      autoUpdate = true;
      upgrade = true;
      cleanup = "zap";
    };

    brews = [ ];

    casks = [
      # Alacritty is installed via Nix in home.nix (Homebrew disabled its cask).
      "discord"
      "firefox"
      "google-chrome"
      "mac-mouse-fix@2"
      "steam"
      "stremio"
      # Uncomment or add GUI apps as needed:
      # "antigravity-cli"
      # "betterdisplay"
      # "nikitabobko/tap/aerospace"
      # "raycast"
      # "iina"
      # "slack"
      # "zoom"
      # "google-drive"
      # "prusaslicer"
    ];
  };

  # --- Nix-Darwin Metadata ---
  system.configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;
  system.stateVersion = 6;
}
