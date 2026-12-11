#!/system/bin/sh

# Copyright (C) 2026 chkndrp
# SPDX-License-Identifier: GPL-3.0-only

QCOM_BATTERY_DIR="/sys/class/qcom-battery"

( # For batterysecret (async)
    while [ ! -d "$QCOM_BATTERY_DIR" ]; 
        do sleep 1
    done
    resetprop vendor.qcom_battery.initialized true
) &

exit 0
