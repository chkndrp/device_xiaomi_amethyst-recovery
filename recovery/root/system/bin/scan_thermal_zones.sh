#!/system/bin/sh

# Copyright (C) 2026 chkndrp
# SPDX-License-Identifier: GPL-3.0-only

SYMLINK_FILE="/opt/cpu_temp"
THERMAL_ZONE_SYSFS="/sys/class/thermal"

THERMAL_ZONE_NAME="cpuss-1"
THERMAL_ZONE_FALLBACK_NAME="cpuss-0"

LOGMSG() {
    level="$1"
    shift
    echo "${level}:[THERMAL] $*" >> /tmp/recovery.log
}

for THERMAL_ZONE_NAME in $THERMAL_ZONE_NAME $THERMAL_ZONE_FALLBACK_NAME; 
    do
        for zone in "$THERMAL_ZONE_SYSFS"/thermal_zone*; 
            do
                if [ ! -d "$zone" ]; 
                    then continue
                fi

                zone_name=$(cat "$zone/type" 2>/dev/null)
                if [ "$zone_name" != "$THERMAL_ZONE_NAME" ];
                    then continue
                fi

                if [ ! -e "$zone/temp" ]; 
                    then
                        LOGMSG "E" "Thermal zone $zone is missing its /temp node"
                        exit 1
                fi

                if [ -f "$SYMLINK_FILE" ]; 
                    then rm -f "$SYMLINK_FILE"
                fi

                if ! ln -sfn "$zone/temp" "$SYMLINK_FILE"; 
                    then
                        LOGMSG "E" "Failed to link $zone/temp to $SYMLINK_FILE"
                        exit 1
                fi

                LOGMSG "I" "Linked $zone/temp to $SYMLINK_FILE"
                exit 0
        done
done

LOGMSG "E" "Thermal zones $THERMAL_ZONE_NAME and $THERMAL_ZONE_FALLBACK_NAME were not found"
exit 1
