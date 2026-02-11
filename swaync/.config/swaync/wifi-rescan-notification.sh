#!/bin/sh

notify-send "Wi-Fi" "$(nmcli -t -f IN-USE,SSID device wifi list | grep -v SSID | awk '{gsub(":"," ")} {gsub("*",">")} {print $0}')" -t 5000
