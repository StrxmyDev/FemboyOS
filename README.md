# FemboyOS

FemboyOS is a community remix of **Arch Linux** built with Archiso. It boots to a Plasma desktop and opens a small welcome wizard on the first graphical login. The wizard includes an optional clothes-shopping step with direct links to clothing searches; users can skip it and use the desktop normally.

The project does not sell products, take payment details, use affiliate links, or require a purchase. Shop links currently open Etsy search results in Firefox.

## Build the ISO

Build on an up-to-date Arch Linux machine with `archiso` and `git` installed:

```sh
sudo pacman -S archiso git
git clone <this-repository>
cd femboyos
sudo bash ./scripts/build-iso.sh
```

The script copies Archiso's `releng` profile into a temporary build profile, overlays this project's files and invokes `mkarchiso`. The resulting ISO and checksum are written to `out/`. Run it in a clean Arch Linux environment; ISO builds need root and substantial free disk space.

To try the ISO, boot it in a virtual machine first. This is an early community remix, not an official Arch Linux release. The live environment includes `archinstall` for guided installation to disk.

## Customize

- Edit `packages.x86_64` to change the live image package set.
- Edit `airootfs/etc/xdg/autostart/femboyos-welcome.desktop` and the welcome app to change first-login behavior.
- `scripts/build-iso.sh` starts from the installed Archiso `releng` profile, so the bootloader and live-system plumbing come from Archiso.

## License

Project-authored files are offered under the MIT License. Arch Linux and included packages retain their own licenses and trademarks.
