#!/bin/bash
# Menguji internet dengan ping ke DNS Google
TARGET="8.8.8.8"

ping -c 2 $TARGET > /dev/null 2>&1

# Jika internet putus/modul Wi-Fi freeze (nilai return bukan 0)
if [ $? -ne 0 ]; then
    # Paksa Wi-Fi internal STB untuk reset & konek ulang
    nmcli device disconnect wlan0
    sleep 2
    nmcli device connect wlan0
fi
