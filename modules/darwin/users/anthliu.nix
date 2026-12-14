{ inputs, ... }:

{
  imports = [ inputs.home-manager.darwinModules.default ];

  # Required by nix-darwin for user-scoped system.defaults & Homebrew activation
  system.primaryUser = "anthliu";

  users.users.anthliu = {
    name = "anthliu";
    home = "/Users/anthliu";
  };

  # Mirror modules/nixos/users/anthliu.nix: integrate Home Manager directly into
  # the nix-darwin generation so system and home share one nixpkgs instance.
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = { inherit inputs; };
    backupFileExtension = "backup";
  };
}
