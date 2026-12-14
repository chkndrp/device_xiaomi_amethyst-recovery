# Copyright (C) 2025-2026 OrangeFox Recovery Project
# Copyright (C) 2026 chkndrp
# SPDX-License-Identifier: GPL-3.0-only

# Inherit from these core configurations
$(call inherit-product, $(SRC_TARGET_DIR)/product/languages_full.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)

# Inherit from common TWRP configuration
$(call inherit-product, vendor/twrp/config/common.mk)

# Inherit from OrangeFox configuration
$(call inherit-product, device/xiaomi/amethyst/fox_amethyst.mk)

# Inherit from device configuration
$(call inherit-product, device/xiaomi/amethyst/device.mk)

PRODUCT_DEVICE := amethyst
PRODUCT_BRAND := Redmi
PRODUCT_MODEL := Redmi Note 14 Pro+ 5G
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_NAME := twrp_$(PRODUCT_DEVICE)

# TWRP - Specifics
TW_DEFAULT_LANGUAGE     := en
TW_USE_TOOLBOX          := true
TW_INCLUDE_NTFS_3G      := true
TW_INCLUDE_RESETPROP    := true
TW_INCLUDE_LIBRESETPROP := true
TW_MAX_BRIGHTNESS       := 4095
TW_DEFAULT_BRIGHTNESS   := 2047
TW_EXTRA_LANGUAGES      := true
TW_EXCLUDE_APEX         := true
TW_INCLUDE_FASTBOOTD    := true
TWRP_INCLUDE_LOGCAT     := true
TW_INCLUDE_WIFI         := true
TW_INCLUDE_PYTHON       := true
TW_NO_SCREEN_BLANK      := true
TW_FRAMERATE            := 120

TW_EXCLUDE_DEFAULT_USB_INIT := true
TW_USE_SERIALNO_PROPERTY_FOR_DEVICE_ID := true

# TWRP - Modules
TW_LOAD_VENDOR_MODULES += "
TW_LOAD_VENDOR_MODULES += panel_event_notifier.ko
TW_LOAD_VENDOR_MODULES += xiaomi_touch.ko
TW_LOAD_VENDOR_MODULES += goodix_core.ko
TW_LOAD_VENDOR_MODULES += focaltech_touch.ko
TW_LOAD_VENDOR_MODULES += adsp_loader_dlkm.ko
TW_LOAD_VENDOR_MODULES += aw8697_haptic.ko
TW_LOAD_VENDOR_MODULES += si_haptic.ko
TW_LOAD_VENDOR_MODULES += qti_battery_charger.ko
TW_LOAD_VENDOR_MODULES += camera.ko
TW_LOAD_VENDOR_MODULES += stm_st54se_gpio.ko
TW_LOAD_VENDOR_MODULES += "

# TWRP - Paths
TW_CUSTOM_CPU_TEMP_PATH := \
    "/opt/cpu_temp"

TW_BRIGHTNESS_PATH := \
    "/sys/class/backlight/panel0-backlight/brightness"

# TWRP - Haptics
TW_SUPPORT_INPUT_AIDL_HAPTICS := true
TW_SUPPORT_INPUT_AIDL_HAPTICS_FQNAME := "IVibrator/vibratorfeature"

# TWRP - Crypto
TW_INCLUDE_CRYPTO               := true
TW_INCLUDE_CRYPTO_FBE           := true
TW_INCLUDE_FBE_METADATA_DECRYPT := true
TW_INCLUDE_OMAPI                := true
