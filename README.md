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

- Sab JunHoX6-1 trees ke against verify kiya gaya hai: sm6375-common (BoardConfigCommon, fstab, recovery rc), fogos ROM tree (lineage-24.0), fogos-kernel prebuilts (modules.load.recovery, 123 GKI modules), proprietary vendor repos (qseecomd + keymaster libs confirmed).
- `libdisplayconfig.qti` / `vendor.display.config@*` fogos vendor dump me nahi hain, isliye tree se hata diye gaye hain (rhodep AERA tree me the).
- Touch driver (goodix gt9916S) GKI kernel me built-in hai — modules list me nahi, aur ofox jaisa hi behaviour.
- Fingerprint unlock abhi disabled hai (`AERA_SUPPORT_FINGERPRINT := 0`); G34 ka stack goodix hai: `android.hardware.biometrics.fingerprint@2.1-goodixservice` + `fingerprint.goodix.default.so` + `libgoodixhwfingerprint.so` — baad me port hoga.
- Keymaster/gatekeeper/vibrator vendor libs tree me bundled nahi hain; `device.mk` vendor dump se qseecomd + keymaster libs copy karta hai (ofox pattern).
- Recovery ramdisk vendor_boot me banta hai (GKI, boot header v4) — boot.img recovery nahi hai is device par.

**Build Command** (AERA-Recovery/android_manifest, branch `aera-16.0`)

```bash
ulimit -n 65536
. build/envsetup.sh
lunch twrp_fogos-bp2a-eng
mka adbd vendorbootimage
```

Local manifest me ye add karo (AERA sync ke baad):

```xml
<project path="device/motorola/fogos" name="JunHoX6-1/aera_android_device_motorola_fogos" remote="github" revision="refs/heads/aera-16" />
<project path="device/motorola/fogos-kernel" name="Motorola-Sedona61/android_device_motorola_fogos-kernel" remote="github" revision="refs/heads/lineage-24.0" />
<project path="vendor/motorola/fogos" name="Motorola-Sedona61/proprietary_vendor_motorola_fogos" remote="github" revision="refs/heads/lineage-24.0" />
<project path="vendor/motorola/sm6375-common" name="Motorola-Sedona61/proprietary_vendor_motorola_sm6375-common" remote="github" revision="refs/heads/lineage-24.0" />
```

Thanks to
@Akky (rhodep AERA base)
JunHoX6-1 (fogos device trees, kernel prebuilts)
OrangeFox / TWRP teams
