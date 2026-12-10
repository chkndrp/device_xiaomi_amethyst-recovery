#!/system/bin/sh

# Copyright (C) 2026 chkndrp
# SPDX-License-Identifier: GPL-3.0-only

# OrangeFox has very basic flashlight support, and it does not work natively for this device.
#
# This workaround creates a virtual torch brightness control node that 
# handles this extra step for OrangeFox, and makes the flashlight feature work.

VIRTUAL_TORCH_DIR=/opt/torch
MAX_NODE=$VIRTUAL_TORCH_DIR/max_brightness
CONTROL_NODE=$VIRTUAL_TORCH_DIR/brightness

BRIGHTNESS_LEVEL=430
PREVIOUS_VAL=-1

chmod 444 $MAX_NODE
chmod 666 $CONTROL_NODE

while sleep 0.1; 
    do
        CURRENT_VAL=$(cat $CONTROL_NODE)

        if [ -z "$CURRENT_VAL" ] || [ "$CURRENT_VAL" = "$PREVIOUS_VAL" ]; 
            then continue
        fi

        PREVIOUS_VAL=$CURRENT_VAL

        if [ "$CURRENT_VAL" -eq 0 ]; 
            then echo 0 > /sys/class/leds/led:switch_0/brightness
            else
                echo $BRIGHTNESS_LEVEL > /sys/class/leds/led:torch_0/brightness
                echo 1 > /sys/class/leds/led:switch_0/brightness
        fi
done
