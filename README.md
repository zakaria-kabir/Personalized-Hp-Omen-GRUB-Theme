# HP OMEN based Theme for GRUB Bootloader

A Modified GRUB Bootloader HP OMEN based theme personalized for ME.

![Preview](Personalized_Hp_Omen/background.png)
![Preview](Screenshots/screenshot.jpg)
![Preview](Screenshots/screenshot02.jpg)

## Install

Extract and Run with

```shell
sudo ./install.sh
```

NOTE: Tested and best viewed on the resoultion 2560x1600

## Uninstall

To remove the theme and restore your original GRUB configuration, run:

```shell
sudo ./uninstall.sh
```

This will:

- Remove the installed theme directory
- Restore your original GRUB configuration (from backup if available)
- Update your GRUB bootloader

## Guides

### [Customize GRUB Menu](CUSTOMIZE_GRUB_MENU.md)

Learn how to customize your GRUB menu by disabling unnecessary items:

- Hide Recovery Mode Entries
- Hide Memory Test (Memtest86+) Entries
- Hide UEFI Firmware Settings
- Hide Advanced Options + Submenus

### [ORIGINAL THEME]: https://github.com/anoopmsivadas/Cyberpunk-GRUB-Theme
