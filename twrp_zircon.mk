#
# SHRP device tree for Xiaomi Redmi Note 13 Pro+ 5G (zircon)
# Maintainer: NixzKyu
# Based on OrangeFox device tree by PR (@Thetradergod):
#   https://github.com/pranshupal9897/orangefox_device_xiaomi_zircon
# SPDX-License-Identifier: Apache-2.0
#

# Inherit base Android 64-bit + virtual A/B vendor_boot ramdisk configs
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota/launch_with_vendor_ramdisk.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/emulated_storage.mk)

# Inherit SHRP/TWRP common config (SHRP 12.1)
$(call inherit-product-if-exists, vendor/shrp/config/common.mk)
$(call inherit-product-if-exists, vendor/twrp/config/common.mk)

# Device specific configs
$(call inherit-product, device/xiaomi/zircon/device.mk)

# Device identifiers
PRODUCT_DEVICE := zircon
PRODUCT_NAME := twrp_zircon
PRODUCT_BRAND := Redmi
PRODUCT_MODEL := 23090RA98G
PRODUCT_MANUFACTURER := Xiaomi

# Vendor boot recovery indicator
PRODUCT_PROPERTY_OVERRIDES += \
    ro.twrp.vendor_boot=true
