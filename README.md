# post-update-check

A small Arch / CachyOS post-update sanity checker for catching common reboot problems after large system updates.

It checks things like:

- installed kernel module trees
- kernel package integrity
- graphics stack packages
- initramfs generation
- boot files
- systemd-boot default entry
- DKMS status
- user-defined critical modules

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/notmayo/post-update-check/main/install.sh | bash
