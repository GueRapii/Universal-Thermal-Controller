#!/system/bin/sh
MODDIR=${0%/*}

# Wait until boot is completed
until [ "$(getprop sys.boot_completed)" -eq 1 ]; do
  sleep 5
done

# Setup web folder in /dev to be writable and structured
mkdir -p /dev/thermal_web/cgi-bin
cp "$MODDIR/index.html" /dev/thermal_web/
cp "$MODDIR/control.sh" /dev/thermal_web/cgi-bin/control
chmod -R 755 /dev/thermal_web

# Find BusyBox (Universal for Magisk & KernelSU)
BUSYBOX="/data/adb/magisk/busybox"
[ ! -f "$BUSYBOX" ] && BUSYBOX="/data/adb/ksu/bin/busybox"
[ ! -f "$BUSYBOX" ] && BUSYBOX="busybox"

# Run web server on port 8080 using detected BusyBox
$BUSYBOX httpd -p 8080 -h /dev/thermal_web

# Background loop to monitor temperature of disabled sensors
(
    last_msg=""
    while true; do
        # Check if notification switch is enabled (flag file exists)
        if [ -f /dev/thermal_web/notify_enabled ]; then
            msg=""
            for z in /sys/class/thermal/thermal_zone*; do
                # Only get sensors with 'disabled' mode
                if [ -f "$z/mode" ] && [ "$(cat "$z/mode")" = "disabled" ]; then
                    type=$(cat "$z/type")
                    temp=$(cat "$z/temp" 2>/dev/null)
                    if [ -n "$temp" ]; then
                        # Convert from millidegree to Celsius
                        msg="${msg}${type}: $((temp / 1000))°C\n"
                    fi
                fi
            done
            
            # Only update notification if the content has changed
            if [ "$msg" != "$last_msg" ]; then
                if [ -n "$msg" ]; then
                    cmd notification post -S bigtext -t "Thermal Monitor (Disabled)" "thermal_monitor" "$msg" > /dev/null 2>&1
                else
                    cmd notification cancel "thermal_monitor"
                fi
                last_msg="$msg"
            fi
        fi
        sleep 5
    done
) &