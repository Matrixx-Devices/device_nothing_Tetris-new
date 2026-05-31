
#
# Copyright (C) 2022 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit some common Matrixx stuff.
$(call inherit-product, vendor/matrixx/config/common_full_phone.mk)

# Enable ADPF pipeline for UI performance
PRODUCT_PRODUCT_PROPERTIES += \
persist.vendor.power.adpf.enable=true \
ro.vendor.powerhal.adpf.enable=true

#gpu
GPU_FREQS_PATH := /sys/devices/platform/13000000.mali/devfreq/available_frequencies
GPU_MIN_FREQ_PATH := /sys/devices/platform/13000000.mali/devfreq/min_freq

# Inherit from Tetris device
$(call inherit-product, device/nothing/Tetris/device.mk)

PRODUCT_NAME := matrixx_Tetris
PRODUCT_DEVICE := Tetris
PRODUCT_BRAND := Nothing
PRODUCT_MANUFACTURER := Nothing
PRODUCT_MODEL := A015

PRODUCT_GMS_CLIENTID_BASE := android-nothing

DEVICE_CODENAME := Tetris

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="Tetris 16 BP2A.250605.031.A3 2602251904 release-keys" \
    BuildFingerprint=Nothing/Tetris/Tetris:16/BP2A.250605.031.A3/2602251904:user/release-keys \
    DeviceProduct=$(DEVICE_CODENAME)

# matrixx
MATRIXX_BUILD_TYPE := OFFICIAL
WITH_GMS := false
TARGET_OPTIMIZED_DEXOPT := true
TARGET_CUSTOM_UDFPS := true
TARGET_BOOT_ANIMATION_RES := 1080
TARGET_SUPPORTED_REFRESH_RATES := 60,120

#Maintainer
MATRIXX_MAINTAINER := Anshuman X

# Pixel Launcher
#TARGET_INCLUDE_PIXEL_LAUNCHER := true
#TARGET_DEFAULT_PIXEL_LAUNCHER := false

# Google Dialer / Telephony
#WITH_GMS_COMMS_SUITE := true

# Google AI Core
#WITH_GMS_AICORE := true

# SurfaceFlinger
$(call soong_config_set,surfaceflinger,frame_rate_category_high,120)
$(call soong_config_set,surfaceflinger,frame_rate_category_min,60)

SURFACE_FLINGER_BOOST := true
