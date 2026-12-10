# AERA Recovery Device configuration for Motorola Moto G34 5G (fogos)

Base: Akkyhere ka rhodep AERA tree, fogos (Moto G34 5G, SM6375/blair, Linux 6.1 GKI) par ported.
Kernel/vendor data: JunHoX6-1 ke fogos trees (device, sm6375-common, fogos-kernel, proprietary vendor).

## Device specification

Basic   | Spec Sheet
-------:|:------------------------
CPU     | Octa-core (2x2.2 GHz Kryo 660 Gold & 6x1.7 GHz Kryo 660 Silver)
CHIPSET | Qualcomm SM6375 (blair) Snapdragon 695 5G (6 nm)
GPU     | Adreno 619
Memory  | 4GB, 8GB
Shipped Android Version | 14
Battery | 5000 mAh
Display | IPS LCD, 120Hz, 720 x 1600 pixels, 20:9 ratio

## Requirements (local manifest)

JunHoX6-1 local manifests (branch `17`) ya apne org ke trees use karo:

- `device/motorola/fogos` -> ye tree
- `device/motorola/fogos-kernel` -> JunHoX6-1/android_device_motorola_fogos-kernel (branch lineage-24.0)
- `device/motorola/sm6375-common` -> JunHoX6-1/android_device_motorola_sm6375-common
- `vendor/motorola/fogos` + `vendor/motorola/sm6375-common` -> proprietary vendor repos
- AERA recovery sources (vendor/twrp config ke saath)

## What's working / expected

- Touch, Brightness, Battery
- Wipe /data (F2FS), Metadata wipe
- Backup && Restore (boot, vendor_boot, data)
- Flashing zips, ADB, ADB sideload, MTP, fastbootd
- FBE decryption (qseecomd + keymaster libs vendor dump se)

## Notes

- Fingerprint unlock abhi disabled hai (`AERA_SUPPORT_FINGERPRINT := 0`); G34 ka fingerprint stack baad me port hoga.
- Keymaster/gatekeeper/vibrator vendor libs tree me bundled nahi hain; `device.mk` vendor dump se qseecomd + keymaster libs copy karta hai (ofox pattern).
- Recovery ramdisk vendor_boot me banta hai (GKI, boot header v4) — boot.img recovery nahi hai is device par.

**Build Command**

```bash
ulimit -n 65536
. build/envsetup.sh
lunch twrp_fogos-bp2a-eng
mka adbd bootimage vendorbootimage
```

Thanks to
@Akky (rhodep AERA base)
JunHoX6-1 (fogos device trees, kernel prebuilts)
OrangeFox / TWRP teams
