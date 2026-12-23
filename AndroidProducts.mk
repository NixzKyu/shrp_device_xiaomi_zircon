#
# SHRP device tree for Xiaomi Redmi Note 13 Pro+ 5G (zircon)
# Maintainer: NixzKyu
# Based on OrangeFox device tree by PR (@Thetradergod):
#   https://github.com/pranshupal9897/orangefox_device_xiaomi_zircon
# SPDX-License-Identifier: Apache-2.0
#

PRODUCT_MAKEFILES := \
    $(LOCAL_DIR)/twrp_zircon.mk

COMMON_LUNCH_CHOICES := \
    twrp_zircon-eng
