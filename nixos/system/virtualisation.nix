{ ... }:

{
  # Podman (совместим с Docker).
  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
  };

  # Виртуализация (virt-manager / libvirt / QEMU).
  virtualisation.libvirtd = {
    enable = true;
    qemu.swtpm.enable = true;
  };
  programs.virt-manager.enable = true;
  virtualisation.spiceUSBRedirection.enable = true;
}
