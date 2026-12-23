
# !! PROJECT DISCONTINUED !!

# SHRP Device Tree — Xiaomi Redmi Note 13 Pro+ 5G (`zircon` / `mt6886`)

SkyHawk Recovery Project (SHRP) device tree for **Redmi Note 13 Pro+ 5G** (`zircon`, `23090RA98G`).

**Maintainer:** NixzKyu  
**Base:** OrangeFox device tree (zircon) by PR (@Thetradergod)  
**Build target:** `twrp_zircon-eng` (SHRP 12.1 manifest, `shrp-12.1`)

## Device Specs (relevant to recovery)

| Property | Value |
|---|---|
| Device | Redmi Note 13 Pro+ 5G (`zircon`) |
| SoC | MediaTek MT6886 |
| Display | 1220x2712, 120Hz |
| A/B | Virtual A/B (`launch_with_vendor_ramdisk`) |
| Boot image | `vendor_boot` v4 (recovery in vendor_boot, no separate recovery/kernel image) |
| Partitions | Dynamic partitions / super (`erofs` logical partitions) |
| Encryption | FBEv2 (`aes-256-xts:aes-256-cts:v2+inlinecrypt_optimized`), metadata decrypt, KeyMint 2.0 (MITEE) |

## Included essentials

- Prebuilt DTB (`prebuilt/dtb`) and MTK boot control / preloader utils.
- Recovery ramdisk: fstab, init rc, ueventd, vintf manifests.
- Vendor blobs/libs for decryption & recovery: keymint (mitee), gatekeeper, vibrator/haptics, TEE supplicant, etc.
- Kernel modules and firmware from the device tree (touch, haptics, display, etc.).
- Build workflow for SHRP 12.1 with Enforcing/Permissive vendor_boot outputs.

## Build (GitHub Actions / local)

```sh
repo init --depth=1 -u https://github.com/SHRP/manifest.git -b shrp-12.1
repo sync -c --no-tags --no-clone-bundle -j4

# place this tree at: device/xiaomi/zircon
source build/envsetup.sh
lunch twrp_zircon-eng
mka vendorbootimage -j$(nproc)
```

Output: `out/target/product/zircon/vendor_boot.img`

## Flash (bootloader)

```sh
fastboot flash vendor_boot_a vendor_boot.img
fastboot flash vendor_boot_b vendor_boot.img
fastboot reboot recovery
```

## Bugs

- AAAKH, THE UI IS SOO HEAVY AND LAG

## Credits

- **NixzKyu** — SHRP device tree port/maintainer.
- **PR (@Thetradergod)** — original OrangeFox device tree for Xiaomi `zircon` (base of this tree):  
  https://github.com/pranshupal9897/orangefox_device_xiaomi_zircon
- [SkyHawk Recovery Project](https://github.com/SHRP)
- [TeamWin Recovery Project](https://github.com/TeamWin) and upstream contributors.

## Notes

- This tree is intended for `zircon` (MT6886). Do **not** flash on other devices.
- Recovery images modify boot/vendor_boot partitions; use at your own risk and keep a known-good backup.
