#!/bin/zsh
# restart-en0.sh
# Cycles the en0 Ethernet interface at boot to fix
# Allen & Heath MIDI Control failing to connect to dLive.
#
# Runs as a LaunchDaemon (root), so no sudo password needed.

LOG="/var/log/restart-en0.log"

echo "$(date '+%Y-%m-%d %H:%M:%S') — Cycling en0..." >> "$LOG"

/sbin/ifconfig en0 down
sleep 5
/sbin/ifconfig en0 up

echo "$(date '+%Y-%m-%d %H:%M:%S') — en0 back up." >> "$LOG"
