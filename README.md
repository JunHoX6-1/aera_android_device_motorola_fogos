# AERA Recovery Device configuration for Motorola Moto G34 5G (fogos)

Base: Akkyhere ka rhodep AERA tree, fogos (Moto G34 5G, SM6375/blair, Linux 6.1 GKI) par ported.
**Self-contained tree** (rhodep ki tarah): kernel prebuilts (`prebuilt/6.1/`) aur
qseecomd + keymaster libs (`recovery/root/vendor/`) tree ke andar bundled hain.
Sirf ye repo chahiye — koi alag kernel/vendor repo nahi.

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

AERA sources (`AERA-Recovery/android_manifest`, branch `aera-16.0`) ke baad bas ye ek repo:

```xml
<project path="device/motorola/fogos" name="JunHoX6-1/aera_android_device_motorola_fogos" remote="github" revision="refs/heads/aera-16" />
```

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
- qseecomd + keymaster libs tree me bundled hain (`recovery/root/vendor/`) — decryption ke liye vendor dump ki zaroorat nahi.
- Recovery ramdisk vendor_boot me banta hai (GKI, boot header v4) — boot.img recovery nahi hai is device par.

**Build Command** (AERA-Recovery/android_manifest, branch `aera-16.0`)

```bash
ulimit -n 65536
. build/envsetup.sh
lunch twrp_fogos-bp2a-eng
mka adbd vendorbootimage
```

Thanks to
@Akky (rhodep AERA base)
JunHoX6-1 (fogos device trees, kernel prebuilts)
OrangeFox / TWRP teams
