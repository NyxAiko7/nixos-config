{ pkgs, ... }:

let
  silentSDDM = builtins.fetchTarball {
    url = "https://github.com/uiriansan/SilentSDDM/archive/8ba4a082409a65465b7221903e91cd4205cceb9c.tar.gz";
    sha256 = "1ka4n8s377nsfzdddfnhhfmi1yvib1r9bkz846d1k819nc0p5y76";
  };
in
{
  imports = [ "${silentSDDM}/nix/module.nix" ];

  programs.silentSDDM = {
    enable = true;
    theme = "rei"; # default | rei | ken | silvia | everforest | catppuccin-* | nord
  };
}
