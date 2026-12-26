# nixos-config

My personal NixOS configuration.

## Screenshots

### Desktop
![Desktop](screenshots/system.png)

### SDDM (SilentSDDM)
![SDDM](screenshots/sddm.png)

## Structure

All NixOS configs are in the [`nixos/`](nixos/) folder:

- `nixos/configuration.nix` - main system configuration
- `nixos/hardware-configuration.nix` - generated hardware configuration
- `nixos/bspwm.nix` - bspwm window manager setup
- `nixos/silent-sddm.nix` - SDDM theme configuration (SilentSDDM, theme: `rei`)
- `nixos/themes.nix` - themes and appearance
- `nixos/nautilus.nix` - Nautilus/file manager related config
- `nixos/nix-ld.nix` - nix-ld setup
- `nixos/mysql.nix` - MySQL/MariaDB configuration
- `nixos/fingerprint.nix` - fingerprint reader support
- `nixos/tlp.nix` - power management (TLP)
- `nixos/senawg.nix` - additional module

## System overview

- **OS:** NixOS
- **Bootloader:** systemd-boot (EFI)
- **Display manager:** SDDM
- **Window manager:** bspwm
- **Shell:** fish
- **Audio:** PipeWire
- **Timezone:** Europe/Moscow

## Usage

Copy the `.nix` files from `nixos/` to `/etc/nixos/` (or adapt them to your setup) and rebuild:

```bash
sudo nixos-rebuild switch
```

> Review and adjust hardware/user-specific settings before using.
