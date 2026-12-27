{ config, pkgs, ... }:

{
  nixpkgs.overlays = [
    (import "${builtins.fetchTarball "https://github.com/r1w1s1/xlibre-nixos/archive/refs/heads/master.tar.gz"}/overlay.nix")
  ];
}


