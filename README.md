# TWRP Device Tree for Motorola G34 5G (fogos) — 6.1 GKI kernel

Updated for the 6.1 GKI kernel (SM6375 / blair) with the recovery ramdisk
shipping inside `vendor_boot` (boot header v4, LZ4 ramdisks), matching the
Sedona61 lineage-24.0 / lineage-24.0-6.1 ROM trees.

## Setup repo tool
Setup repo tool from here https://source.android.com/setup/develop#installing-repo

## Compile

Sync TWRP manifest:

```
repo init --depth=1 -u https://github.com/minimal-manifest-twrp/platform_manifest_twrp_aosp.git -b twrp-12.1
```

Make a directory named local_manifests under .repo, and create a new manifest file, for example fogos.xml
and then paste the following

```xml
<?xml version="1.0" encoding="UTF-8"?>
<manifest>
<remote name="github"
	fetch="https://github.com/" />

<project path="device/motorola/fogos"
	name="JunHoX6-1/aera_android_device_motorola_fogos"
	remote="github"
	revision="twrp-12.1-6.1"
	clone-depth="1" />
</manifest>
```

Then sync:

```
repo sync
```

Build:

```
source build/envsetup.sh
lunch twrp_fogos-eng
mka adbd vendorbootimage
```

Output: `out/target/product/fogos/vendor_boot.img`

## Flash

```
adb reboot bootloader
fastboot flash vendor_boot out/target/product/fogos/vendor_boot.img
```

## Notes

- Kernel, dtb, dtbo and all 6.1 GKI vendor ramdisk modules are bundled in
  `prebuilt/6.1/` (self-contained tree, no external kernel repo needed).
- Touch (goodix gt9916S) is built into the 6.1 GKI kernel — no touch modules.
- Haptics modules (`leds-qpnp-vibrator-ldo`, `ldo_vibrator_mmi`) ship in
  `prebuilt/6.1/vendor_modules/`.
- `recovery.fstab` matches the 6.1 ROM (erofs/ext4, vendor_dlkm, UFS sysfs path).
