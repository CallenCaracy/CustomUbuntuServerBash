#!/bin/bash

# Exit if not run as root
if [[ $EUID -ne 0 ]]; then
   echo "Please run as root (use sudo)"
   exit 1
fi

echo "=== Starting Log Cleanup: $(date) ==="

# 1. Trim systemd journal logs to 100MB
journalctl --vacuum-size=100M

# 2. Remove old rotated Suricata backups and compressed logs older than 3 days
if [ -d "/var/log/suricata" ]; then
    find /var/log/suricata -type f \( -name "*.backup" -o -name "*.gz" -o -name "*.1" \) -mtime +3 -delete
fi

# 3. Remove archived Zeek logs older than 7 days (keeps current/ folder untouched)
if [ -d "/usr/local/zeek/logs" ]; then
    find /usr/local/zeek/logs -mindepth 1 -maxdepth 1 -type d ! -name "current" ! -name "stats" -mtime +7 -exec rm -rf {} +
fi

# 4. Remove old compressed system logs in /var/log older than 7 days
find /var/log -type f -name "*.gz" -mtime +7 -delete

# 5. Clean APT package cache
apt-get clean

echo "=== Cleanup Complete! Current Disk Usage: ==="
df -h /