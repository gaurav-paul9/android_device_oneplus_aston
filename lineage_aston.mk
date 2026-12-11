#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from aston device
$(call inherit-product, device/oneplus/aston/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Lunaris-Specific Flags
PRODUCT_NO_CAMERA:= false
TARGET_BOOT_ANIMATION_RES := 1080
TARGET_DISABLE_EPPE := true
WITH_GMS := true
WITH_BCR := true
TARGET_SUPPORTS_QUICK_TAP := true
TARGET_CUSTOM_UDFPS := true
TARGET_INCLUDE_LIVE_WALLPAPERS := true
TARGET_SUPPORTS_GOOGLE_FILES := true
TARGET_INCLUDE_WEATHER := true
TARGET_SUPPORTS_GOOGLE_TELEPHONY := false
USE_REALITY_ENGINE := true
SURFACE_FLINGER_BOOST := true
TARGET_OPTIMIZED_DEXOPT := true
USE_ADVANCED_DISPLAY_COLOR := true
WITH_PIXEL_LAUNCHER := false

PRODUCT_NAME := lineage_aston
PRODUCT_DEVICE := aston
PRODUCT_MANUFACTURER := OnePlus
PRODUCT_BRAND := OnePlus
PRODUCT_MODEL := CPH2585

PRODUCT_GMS_CLIENTID_BASE := android-oneplus

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="qssi-user 16 BP2A.250605.015 1793891100562 release-keys" \
    BuildFingerprint=OnePlus/CPH2585IN/OP5D35L1:16/TP1A.220905.001/U.R4T3.132585f_13b1dea_13b1de9:user/release-keys \
    DeviceName=OP5D35L1 \
    DeviceProduct=CPH2585 \
    SystemDevice=OP5D35L1 \
    SystemName=CPH2585

$(call inherit-product, vendor/lunaris-priv/keys/keys.mk)
