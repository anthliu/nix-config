{
  lib,
  options,
  pkgs,
  ...
}:

{
  config = lib.mkMerge [
    {
      stylix = {
        enable = true;
        # nixpkgs/home-manager unstable can roll to a new release cycle before
        # Stylix updates its release check string.
        enableReleaseChecks = false;
        image = ../../assets/autumn-fuji.png;
        base16Scheme = "${pkgs.base16-schemes}/share/themes/horizon-dark.yaml";

        cursor = {
          package = pkgs.adwaita-icon-theme;
          name = "Adwaita";
          size = 24;
        };

        fonts = {
          monospace = {
            package = pkgs.nerd-fonts.fira-code;
            name = "FiraCode Nerd Font Mono";
          };
          sansSerif = {
            package = pkgs.inter;
            name = "Inter";
          };
          serif = {
            package = pkgs.inter;
            name = "Inter";
          };
          sizes = {
            terminal = 11;
            applications = 11;
            desktop = 11;
          };
        };

        targets.gnome.enable = true;
        targets.gtk.enable = true;
      };
    }

    (lib.optionalAttrs (options.stylix.targets ? firefox) {
      stylix.targets.firefox.profileNames = [ "default" ];
    })

    # Disable unused River target to avoid upstream Stylix warning from
    # Home Manager's river -> river-classic option rename.
    (lib.optionalAttrs (options.stylix.targets ? river) {
      stylix.targets.river.enable = false;
    })
  ];
}
