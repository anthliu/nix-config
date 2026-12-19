{ lib, pkgs, ... }:

{
  home.packages = [
    pkgs.llama-cpp
  ]
  ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [
    pkgs.nvtop
  ];
}
