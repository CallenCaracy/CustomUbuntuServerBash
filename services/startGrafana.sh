#!/bin/bash

echo "Booting up..."; sleep 1

# Start Loki
sudo systemctl start loki

# Start Grafana
sudo systemctl start grafana-server

# Wait for services
sleep 3

# Check status
if systemctl is-active --quiet loki; then
    echo "[+] Loki is running"
else
    echo "[-] Loki failed to start"
fi

if systemctl is-active --quiet grafana-server; then
    echo "[+] Grafana is running"
else
    echo "[-] Grafana failed to start"
fi

# Open Grafana
xdg-open http://localhost:3000 &

echo "SOC Lab started."
