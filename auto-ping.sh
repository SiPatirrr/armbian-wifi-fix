#!/bin/bash
TARGET="8.8.8.8"

ping -c 2 $TARGET > /dev/null 2>&1

if [ $? -ne 0 ]; then
    nmcli device disconnect wlan0
    sleep 2
    nmcli device connect wlan0
fi
