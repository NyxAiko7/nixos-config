{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./system
    ./software
  ];

  # This value determines the NixOS release with which your system is to be compatible.
  # Do NOT change this value unless you have manually inspected all the changes it would make
  # to your configuration, and migrated your data accordingly.
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.11"; # Did you read the comment?
}
