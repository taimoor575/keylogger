#!/bin/bash

WATCH_DIR="/home/user/Desktop"

echo "[INFO] Monitoring $WATCH_DIR for suspicious Python/keylogger activity..."
echo "-----------------------------------------------"

# Array to track files already flagged to avoid same process from setting off constant alarms
declare -A DETECTED_FILES

inotifywait -m --recursive "$WATCH_DIR" -e open -e modify -e create --format '%w%f %e' |
while read FILE EVENT; do

    # Skip if already detected and flagged
    if [[ ${DETECTED_FILES["$FILE"]} ]]; then
        continue
    fi

    EXT="${FILE##*.}"

    FLAG=false

    #Look for suspicious Python scripts (pynput)
    if [[ "$EXT" == "py" ]]; then
        if grep -qiE 'pynput|keyboard|listener|Key|evdev|input/event' "$FILE" 2>/dev/null; then
            FLAG=true
        fi
    fi

    #and /dev/input
    if grep -qi "/dev/input" "$FILE" 2>/dev/null; then
        FLAG=true
    fi

    # If suspicious
    if [[ "$FLAG" == true ]]; then
        echo -e "\n🚨 Possible KEYLOGGER detected!"
        echo "Suspicious file: $FILE"
        echo -e "\nkill PID / Deletion of program is advised\n"
        DETECTED_FILES["$FILE"]=1

        echo "-----------------------------------"

        #Find running process
        PROC_ID=$(pgrep -f "$FILE")

        if [[ ! -z "$PROC_ID" ]]; then
            echo "🚨 Possible running process found:"
            ps -p "$PROC_ID"
        else
            echo "No running process found for this file."
        fi

        echo "-----------------------------------"
    fi

done

