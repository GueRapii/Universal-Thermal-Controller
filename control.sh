#!/system/bin/sh
echo "Content-type: text/plain"
echo ""

case "$QUERY_STRING" in
    *action=engine_off*)
        start thermal-engine; start thermald; start vendor.thermal-engine; start vendor.thermald
        echo "Thermal Engine Enabled"
        ;;
    *action=engine_on*)
        stop thermal-engine; stop thermald; stop vendor.thermal-engine; stop vendor.thermald
        echo "Thermal Engine Disabled"
        ;;
    *action=core_off*)
        [ -f /sys/module/msm_thermal/core_control/enabled ] && echo 1 > /sys/module/msm_thermal/core_control/enabled
        echo "Core Control Enabled"
        ;;
    *action=core_on*)
        [ -f /sys/module/msm_thermal/core_control/enabled ] && echo 0 > /sys/module/msm_thermal/core_control/enabled
        echo "Core Control Disabled"
        ;;
    *action=zones_off*)
        for z in /sys/class/thermal/thermal_zone*; do [ -f "$z/mode" ] && echo "enabled" > "$z/mode"; done
        echo "All Zones Enabled"
        ;;
    *action=zones_on*)
        for z in /sys/class/thermal/thermal_zone*; do [ -f "$z/mode" ] && echo "disabled" > "$z/mode"; done
        echo "All Zones Disabled"
        ;;
    *action=all_off*)
        start thermal-engine; start thermald; start vendor.thermal-engine; start vendor.thermald
        [ -f /sys/module/msm_thermal/core_control/enabled ] && echo 1 > /sys/module/msm_thermal/core_control/enabled
        for z in /sys/class/thermal/thermal_zone*; do [ -f "$z/mode" ] && echo "enabled" > "$z/mode"; done
        echo "Everything Enabled"
        ;;
    *action=all_on*)
        stop thermal-engine; stop thermald; stop vendor.thermal-engine; stop vendor.thermald
        [ -f /sys/module/msm_thermal/core_control/enabled ] && echo 0 > /sys/module/msm_thermal/core_control/enabled
        for z in /sys/class/thermal/thermal_zone*; do [ -f "$z/mode" ] && echo "disabled" > "$z/mode"; done
        echo "Everything Disabled"
        ;;
    *action=bcl_off*)
        for b in /sys/devices/virtual/bcl/bcl*/mode; do [ -f "$b" ] && echo "enabled" > "$b"; done
        echo "BCL Enabled"
        ;;
    *action=bcl_on*)
        for b in /sys/devices/virtual/bcl/bcl*/mode; do [ -f "$b" ] && echo "disabled" > "$b"; done
        echo "BCL Disabled"
        ;;
    *action=notify_off*)
        rm -f /dev/thermal_web/notify_enabled
        cmd notification cancel "thermal_monitor"
        echo "Notification Disabled"
        ;;
    *action=notify_on*)
        touch /dev/thermal_web/notify_enabled
        echo "Notification Enabled"
        ;;
    *action=get_sensors*)
        echo "["
        first=1
        for z in /sys/class/thermal/thermal_zone*; do
            [ $first -eq 0 ] && echo ","
            type=$(cat "$z/type")
            temp=$(cat "$z/temp" 2>/dev/null || echo 0)
            echo "{\"n\":\"$type\",\"t\":$temp}"
            first=0
        done
        echo "]"
        ;;
    *)
        echo "Unknown Action"
        ;;
esac