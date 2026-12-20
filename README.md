# plymouth-theme-geeko

A Plymouth boot splash for openSUSE Tumbleweed: the Geeko centered on a black
background, a thin progress bar, and a matching password prompt for encrypted
disks.

## Install (openSUSE Tumbleweed)

```bash
sudo zypper addrepo --refresh --priority 120 \
  https://download.opensuse.org/repositories/home:/Ludoclt/openSUSE_Tumbleweed/ home_Ludoclt
sudo zypper install plymouth-theme-geeko
sudo plymouth-theme-geeko-setup
```

The kernel command line must contain `splash=silent quiet`:

- systemd-boot / grub2-bls: append it to `/etc/kernel/cmdline`, then
  `sudo sdbootutil update-all-entries`;
- GRUB: add it to `GRUB_CMDLINE_LINUX_DEFAULT` in `/etc/default/grub`, then
  `sudo update-bootloader --refresh`.

## Why a setup command

- **Logo**: openSUSE logos are "all rights reserved", so the package does not
  ship the Geeko. `plymouth-theme-geeko-setup` downloads it from the official
  [openSUSE/artwork](https://github.com/openSUSE/artwork) repository (or uses
  a local SVG with `--logo FILE`).
- **Sharpness**: Plymouth's image scaling leaves jagged edges, so every image
  is rendered at its exact size for the screen's native resolution. Run the
  command again after changing the internal screen, or force a resolution
  with `--screen 2560x1600`.

The generated images are declared as `%ghost` files: the package owns them
and removes them on uninstall.

## Options

```
plymouth-theme-geeko-setup [--screen WxH] [--logo FILE] [--logo-url URL]
                           [--no-activate] [--rebuild-initrd]
```

## Preview without rebooting

From a text console (Ctrl+Alt+F3), not from a graphical session:

```bash
sudo plymouthd; sudo plymouth --show-splash; sleep 5; sudo plymouth quit
```

## Uninstall

```bash
sudo zypper remove plymouth-theme-geeko
```

If the theme is active, the package switches back to openSUSE's default
theme and rebuilds the initrd before removing its files.

## Repository layout

| Path | Content |
|---|---|
| `src/geeko.plymouth` | Theme declaration read by Plymouth |
| `src/geeko.script` | Theme logic (Plymouth script language) |
| `src/plymouth-theme-geeko-setup` | Setup command: logo, images, activation, initrd |
| `Makefile` | `make install DESTDIR=...` used by the RPM build |
| `packaging/plymouth-theme-geeko.spec` | RPM recipe, built on OBS |
| `packaging/plymouth-theme-geeko.changes` | Package changelog (OBS format) |
| `packaging/_service` | Downloads the release tarball from GitHub into the OBS package |

## License

MIT for this project. The openSUSE Geeko logo is a trademark of the openSUSE
Project and is not part of this repository.
