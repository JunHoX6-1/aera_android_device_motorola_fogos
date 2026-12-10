# Platform
DEVICE_PATH := device/motorola/fogos
KERNEL_PREBUILT_PATH := device/motorola/fogos-kernel/6.1

TARGET_BOARD_PLATFORM := blair
OVERRIDE_QCOM_HARDWARE_VARIANT := sm6375-6.1
BOARD_USES_QCOM_HARDWARE := true
TARGET_NO_BOOTLOADER := true
TARGET_USES_UEFI := true

# Assert
TARGET_OTA_ASSERT_DEVICE := fogos

# Bootloader
TARGET_BOOTLOADER_BOARD_NAME := $(PRODUCT_DEVICE)

# Architecture
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a-branchprot
TARGET_CPU_ABI := arm64-v8a
TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv8-a
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_CPU_VARIANT := generic
TARGET_CPU_VARIANT_RUNTIME := kryo300

# A/B & Virtual A/B device flags
AB_OTA_UPDATER := true
BOARD_USES_RECOVERY_AS_BOOT := false
TARGET_NO_RECOVERY := false

# Bootimg configuration (GKI, recovery ramdisk lives in vendor_boot)
BOARD_BOOT_HEADER_VERSION := 4
BOARD_KERNEL_BASE := 0x00000000
BOARD_KERNEL_PAGESIZE := 4096
BOARD_KERNEL_IMAGE_NAME := Image
BOARD_RAMDISK_USE_LZ4 := true
BOARD_MKBOOTIMG_ARGS += --header_version $(BOARD_BOOT_HEADER_VERSION)
BOARD_INCLUDE_DTB_IN_BOOTIMG := true
TARGET_NEEDS_DTBOIMAGE := true
AERA_FORCE_PREBUILT_KERNEL := true
TARGET_FORCE_PREBUILT_KERNEL := true
TARGET_PREBUILT_KERNEL := $(KERNEL_PREBUILT_PATH)/Image
BOARD_PREBUILT_DTBIMAGE_DIR := $(KERNEL_PREBUILT_PATH)/dtb
BOARD_PREBUILT_DTBOIMAGE := $(KERNEL_PREBUILT_PATH)/dtbo.img
BOARD_KERNEL_CMDLINE := \
    androidboot.console=ttyMSM0 \
    androidboot.serialconsole=0 \
    androidboot.hardware=qcom \
    androidboot.memcg=1 \
    androidboot.usbcontroller=4e00000.dwc3 \
    console=ttyMSM0,115200n8 \
    ip6table_raw.raw_before_defrag=1 \
    iptable_raw.raw_before_defrag=1 \
    androidboot.selinux=permissive \
    log_buf_len=2M \
    pstore.compress=none
BOARD_KERNEL_CMDLINE += androidboot.hab.product=fogos androidboot.hab.cid=50 androidboot.hab.csv=8

# GKI recovery kernel modules from the fogos-kernel prebuilts
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD := $(strip $(shell cat $(KERNEL_PREBUILT_PATH)/modules.load.recovery))
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD)
BOARD_VENDOR_RAMDISK_KERNEL_MODULES := $(addprefix $(KERNEL_PREBUILT_PATH)/modules/,$(BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD))
BOARD_DO_NOT_STRIP_VENDOR_MODULES := true
ALLOW_MISSING_DEPENDENCIES := true

# Memorycard fix
BOARD_SUPPRESS_SECURE_ERASE := true
AERA_USE_FSCRYPT_POLICY := 1

# Metadata partition
BOARD_USES_METADATA_PARTITION := true

# Dynamic Partition && Super
BOARD_SUPER_PARTITION_SIZE := 5905580032
BOARD_MOT_DP_GROUP_SIZE := 5901385728 # BOARD_SUPER_PARTITION_SIZE - 4MB
BOARD_SUPER_PARTITION_GROUPS := moto_dynamic_partitions
BOARD_MOT_DP_GROUP_PARTITION_LIST := system system_ext product vendor vendor_dlkm
BOARD_MOTO_DYNAMIC_PARTITIONS_SIZE := 5901385728

# File Systems
BOARD_FLASH_BLOCK_SIZE := 131072 # (BOARD_KERNEL_PAGESIZE * 32)
BOARD_HAS_LARGE_FILESYSTEM := true
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := f2fs

# Workaround for error copying vendor files to recovery ramdisk
TARGET_COPY_OUT_VENDOR := vendor
TARGET_COPY_OUT_PRODUCT := product
TARGET_COPY_OUT_SYSTEM_EXT := system_ext
TARGET_COPY_OUT_SYSTEM := system

# Adjusted flags for decryption
PLATFORM_SECURITY_PATCH := 2099-12-31
VENDOR_SECURITY_PATCH := 2099-12-31
PLATFORM_VERSION := 99.87.36
PLATFORM_VERSION_LAST_STABLE := $(PLATFORM_VERSION)

# Recovery (ramdisk in vendor_boot)
BOARD_INCLUDE_RECOVERY_RAMDISK_IN_VENDOR_BOOT := true
BOARD_MOVE_RECOVERY_RESOURCES_TO_VENDOR_BOOT := true
BOARD_MOVE_GSI_AVB_KEYS_TO_VENDOR_BOOT := true
BOARD_EXCLUDE_KERNEL_FROM_RECOVERY_IMAGE := false
BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE := 100663296
BOARD_BOOTIMAGE_PARTITION_SIZE := 100663296
BOARD_DTBOIMG_PARTITION_SIZE := 25165824
TARGET_RECOVERY_PIXEL_FORMAT := RGBX_8888
TARGET_RECOVERY_UI_MARGIN_HEIGHT := 90
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true

# Fix for copying *.ko
BUILD_BROKEN_ELF_PREBUILT_PRODUCT_COPY_FILES := true

##### TWRP / OrangeFox Flags #####
AERA_THEME := portrait_mdpi
RECOVERY_SDCARD_ON_DATA := true
TARGET_RECOVERY_QCOM_RTC_FIX := true
AERA_EXTRA_LANGUAGES := true
AERA_INCLUDE_NTFS_3G := true
AERA_USE_TOOLBOX := true
AERA_INCLUDE_RESETPROP := true
AERA_INCLUDE_REPACKTOOLS := true
AERA_INPUT_BLACKLIST := "hbtp_vm"

# Display & Backlight Fixes (Moto G34 5G)
AERA_BRIGHTNESS_PATH := "/sys/class/backlight/panel0-backlight/brightness"
AERA_DEFAULT_BRIGHTNESS := 200
AERA_MAX_BRIGHTNESS := 4095
AERA_NO_SCREEN_BLANK := true
AERA_SCREEN_BLANK_ON_BOOT := true

# Logging & Services
TARGET_USES_LOGD := true
TARGET_USES_MKE2FS := true
AERA_EXCLUDE_APEX := true
AERA_FRAMERATE := 60
AERA_USE_LEGACY_BATTERY_SERVICES := true
AERA_ALLOW_REWRITE_SUPER_METADATA := true
AERA_INCLUDE_LPDUMP := true
AERA_HAS_EDL_MODE := true

# USB & Fastbootd (AERA_EXCLUDE_DEFAULT_USB_INIT disabled taaki ADB zinda rahe)
AERA_EXCLUDE_DEFAULT_USB_INIT := true

# Kernel module loading for touch, battery etc (GKI prebuilts)
AERA_LOAD_VENDOR_MODULES := $(shell echo "$(shell ls $(KERNEL_PREBUILT_PATH)/modules 2>/dev/null)")
AERA_LOAD_VENDOR_BOOT_MODULES := true

# Crypto
AERA_INCLUDE_CRYPTO := true
AERA_INCLUDE_CRYPTO_FBE := true
AERA_INCLUDE_FBE_METADATA_DECRYPT := true
BOARD_USES_QCOM_FBE_DECRYPTION := true

# Required Linker Config and Hardware Libraries (Including DRM & Display HALs)
TARGET_RECOVERY_DEVICE_MODULES += \
    ld.config.txt \
    libboot_control_qti \
    libion \
    libdrm \
    libdisplayconfig.qti \
    libxml2 \
    vendor.display.config@1.0 \
    vendor.display.config@2.0

RECOVERY_LIBRARY_SOURCE_FILES += \
    $(TARGET_OUT_SHARED_LIBRARIES)/libion.so \
    $(TARGET_OUT_SHARED_LIBRARIES)/libxml2.so \
    $(TARGET_OUT_SYSTEM_EXT_SHARED_LIBRARIES)/libdisplayconfig.qti.so \
    $(TARGET_OUT_SYSTEM_EXT_SHARED_LIBRARIES)/vendor.display.config@1.0.so \
    $(TARGET_OUT_SYSTEM_EXT_SHARED_LIBRARIES)/vendor.display.config@2.0.so

# AVB
BOARD_AVB_ENABLE := true
BOARD_AVB_MAKE_VBMETA_IMAGE_ARGS += --flags 3
BOARD_AVB_VBMETA_SYSTEM := product system system_ext
BOARD_AVB_VBMETA_SYSTEM_KEY_PATH := external/avb/test/data/testkey_rsa2048.pem
BOARD_AVB_VBMETA_SYSTEM_ALGORITHM := SHA256_RSA2048
BOARD_AVB_VBMETA_SYSTEM_ROLLBACK_INDEX := $(PLATFORM_SECURITY_PATCH_TIMESTAMP)
BOARD_AVB_VBMETA_SYSTEM_ROLLBACK_INDEX_LOCATION := 1

# Extras
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# Additional AERA Utilities
AERA_INCLUDE_LIBRESETPROP := true
AERA_INCLUDE_LOGCAT := true
AERA_INCLUDE_FASTBOOTD := true

# Security Patch Spoofing for Keymaster Decryption
VENDOR_SECURITY_PATCH := $(PLATFORM_SECURITY_PATCH)
BOOT_SECURITY_PATCH := $(PLATFORM_SECURITY_PATCH)

# Expand the XZ-compressed runtime in RAM during early init.
AERA_USE_EXTREME_COMPRESSION := 1

# Virtual A/B & Prebuilt Kernel Flags
AERA_NO_BIND_SYSTEM := true
AERA_SKIP_ADDITIONAL_FSTAB := true

# Fingerprint (G34 stack port pending; base recovery pehle working lao)
AERA_SUPPORT_FINGERPRINT := 0

# Flashlight (V4L2 camera-subdev flash only; koi verified sysfs LED class nahi fogos par)
OF_FLASHLIGHT_ENABLE := 0
