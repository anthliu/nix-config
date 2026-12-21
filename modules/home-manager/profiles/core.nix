{ lib, pkgs, ... }:

{
  imports = [
    ../features/vim.nix
  ];

  programs.bash.enable = true;

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
  };

  programs.starship = {
    enable = true;
    enableBashIntegration = true;
    enableZshIntegration = true;
    settings = {
      add_newline = false;
      format = "$username$hostname$directory$git_branch$git_status$nix_shell$character";

      username = {
        format = "[$user@]($style)";
        style_user = "cyan";
        style_root = "bold red";
        show_always = false;
      };

      hostname = {
        ssh_only = false;
        format = "[$hostname]($style) ";
        style = "cyan";
      };

      directory = {
        style = "bold blue";
        truncation_length = 3;
        truncation_symbol = "…/";
        truncate_to_repo = false;
      };

      git_branch = {
        format = "[$branch]($style) ";
        style = "purple";
      };

      git_status = {
        format = "([$all_status$ahead_behind]($style) )";
        style = "yellow";
      };

      nix_shell = {
        format = "[nix]($style) ";
        style = "bright-black";
      };

      character = {
        success_symbol = "[❯](bold green)";
        error_symbol = "[❯](bold red)";
      };
    };
  };

  home.username = "anthliu";
  home.homeDirectory =
    if pkgs.stdenv.hostPlatform.isDarwin then "/Users/anthliu" else "/home/anthliu";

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

  programs.fzf = {
    enable = true;
    enableBashIntegration = true;
    enableZshIntegration = true;
  };

  programs.eza = {
    enable = true;
    enableBashIntegration = true;
    enableZshIntegration = true;
    git = true;
    icons = "auto";
  };

  programs.bat.enable = true;

  programs.tealdeer = {
    enable = true;
    settings.updates.auto_update = true;
  };

  home.packages = with pkgs; [
    htop
    tree
    ripgrep
    jq
    fd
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
