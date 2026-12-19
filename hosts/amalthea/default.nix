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
  # .app bundles. Keep updates explicit (run `brew update && brew upgrade`
  # manually) so `darwin-rebuild switch` stays fast, offline-safe, and aligned
  # with the NixOS hosts. `cleanup = "uninstall"` removes undeclared casks
  # without wiping their ~/Library app data.
  homebrew = {
    enable = true;
    onActivation = {
      autoUpdate = false;
      upgrade = false;
      cleanup = "uninstall";
    };

    brews = [ ];

    casks = [
      # Alacritty is installed via Nix in home.nix (Homebrew disabled its cask).
      # Antigravity CLI (`agy`) is installed via `antigravity-nix` in dev.nix.
      "antigravity"
      "discord"
      "firefox"
      "google-chrome"
      "mac-mouse-fix@2"
      "steam"
      "stremio"
      # Uncomment or add GUI apps as needed:
      # "antigravity-ide"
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
