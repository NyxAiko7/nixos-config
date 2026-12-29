{ pkgs, ... }:

{
  users.users."aiko" = {
    isNormalUser = true;
    description = "aiko";
    extraGroups = [ "networkmanager" "wheel" "libvirtd" "kvm" ];
    shell = pkgs.fish;
    packages = with pkgs; [
      kdePackages.kate
      # thunderbird
    ];
  };

  programs.fish.enable = true;
}
