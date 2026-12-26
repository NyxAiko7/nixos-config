# nixos-config

My personal NixOS configuration.

## Screenshots

### Desktop
![Desktop](screenshots/system.png)

### SDDM (SilentSDDM)
![SDDM](screenshots/sddm.png)

## What's inside

- `configuration.nix` - main system configuration
- `hardware-configuration.nix` - generated hardware configuration
- `bspwm.nix` - bspwm window manager setup
- `silent-sddm.nix` - SDDM theme configuration (SilentSDDM, theme: `rei`)
- `themes.nix` - themes and appearance
- `nautilus.nix` - Nautilus/file manager related config
- `nix-ld.nix` - nix-ld setup
- `mysql.nix` - MySQL/MariaDB configuration
- `fingerprint.nix` - fingerprint reader support
- `tlp.nix` - power management (TLP)
- `senawg.nix` - additional module

## System overview

- **OS:** NixOS
- **Bootloader:** systemd-boot (EFI)
- **Display manager:** SDDM
- **Window manager:** bspwm
- **Shell:** fish
- **Audio:** PipeWire
- **Timezone:** Europe/Moscow

## Usage

Copy the `.nix` files to `/etc/nixos/` (or adapt them to your setup) and rebuild:

```bash
sudo nixos-rebuild switch
```

> Review and adjust hardware/user-specific settings before using.
