{
  inputs,
  lib,
  pkgs,
  ...
}:

let
  inherit (pkgs.stdenv.hostPlatform) system;
in
{
  home.packages =
    (with pkgs; [
      uv
      dos2unix
      (python313.withPackages (ps: [ ps.tkinter ]))

      inputs.claude-code.packages.${system}.default
      inputs.codex-cli-nix.packages.${system}.default
      pi-coding-agent

      texliveFull
      poppler-utils
    ])
    # On macOS, rely on Xcode CLT / Apple clang instead of pulling in GNU gcc.
    ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [ pkgs.gcc ]
    ++ lib.optionals ((inputs.antigravity-nix.packages.${system} or { }) ? google-antigravity-cli) [
      inputs.antigravity-nix.packages.${system}.google-antigravity-cli
    ];
}
