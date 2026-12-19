{ lib, pkgs, ... }:

{
  imports = [
    ../features/vim.nix
  ];

  programs.bash.enable = true;

  home.username = "anthliu";
  home.homeDirectory = if pkgs.stdenv.hostPlatform.isDarwin then "/Users/anthliu" else "/home/anthliu";

  programs.git = {
    enable = true;
    ignores = [ ".DS_Store" ];

    settings = {
      init.defaultBranch = "main";
      user.name = "Anthony Liu";
      user.email = "anthzliu@gmail.com";
      # safe.directory = "/home/anthliu/nix-config"; # useful if git complains about ownership
    };
  };

  programs.ssh = {
    enable = true;

    # If you find SSH stops working for other servers, comment this line out.
    enableDefaultConfig = false;

    # Attribute names become `Host <name>` blocks; values are literal
    # ssh_config(5) keywords.
    settings = {
      "github.com" = {
        HostName = "github.com";
        User = "git";
        IdentityFile = "~/.ssh/id_ed25519";
        IdentitiesOnly = true;
      };
    }
    // lib.optionalAttrs pkgs.stdenv.hostPlatform.isDarwin {
      "*" = {
        AddKeysToAgent = "yes";
        UseKeychain = "yes";
      };
    };

  };

  home.packages = with pkgs; [
    htop
    tree
    ripgrep
    jq
    fzf
    bat
    eza
    fd
    tealdeer
    ncdu
    dust

    # Compression Utilities
    zip
    unzip
    p7zip
    xz
    zstd
    unrar
  ];
}
