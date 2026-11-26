#!/bin/bash

programDIR=$"$(cd "$(dirname "$0")" && pwd)"
source "$programDIR/helpers/colors.sh"
source "$programDIR/helpers/string.sh"
user=$(whoami)

SERVICES=(
        "Grafana"
        "Loki"
        "RSyslog"
        "Suricata"
        "IpTables & Uncomplicated Firewall (UFW)"
        "Damn Vulnerable Web Application (DVWA) - Apache2"
        "ModSecurity - Apache2"
        "Splunk - Manual Startup Only"
        "Zeek - Manual Startup Only"
        "Wazuh"
        "Tailscale"
        "SSH"
)

exitNumber=$(( ${#SERVICES[@]} + 1 ))

declare -A SYSTEM_MAP
SYSTEM_MAP=(
        ["Grafana"]="grafana-server"
        ["Loki"]="loki"
        ["RSyslog"]="rsyslog"
        ["Suricata"]="suricata"
        ["IpTables & Uncomplicated Firewall (UFW)"]="ufw"
        ["Damn Vulnerable Web Application (DVWA) - Apache2"]="apache2"
        ["ModSecurity - Apache2"]="apache2"
        ["Splunk"]="splunk"
        ["Zeek"]="zeek"
        ["Wazuh"]="wazuh-manager"
        ["Tailscale"]="tailscaled"
        ["SSH"]="ssh"
)

string::asciiArtPrint
string::header "$CYAN" "Hello master $user, how may I serve you?"

until [[ "$choice" == "$exitNumber" ]]; do
        for i in "${!SERVICES[@]}"; do
                name="${SERVICES[$i]}"
                sys_service="${SYSTEM_MAP[$name]}"

                if systemctl is-active --quiet "$sys_service" 2>/dev/null; then
                        statusTag="${GREEN}[RUNNING]${RESET}"
                else
                        statusTag="${RED}[STOPPED]${RESET}"
                fi

                string::serviceStatus "${CYAN}" "$(( i + 1 ))" "${name}" "${statusTag}"
        done
        string::serviceStatus "${CYAN}" "$exitNumber" "Exit" ""

        read -p "What is your will to happen: " choice

        case $choice in
                1) bash "$programDIR/services/startGrafana.sh" ;;
                2) bash "$programDIR/services/startLoki.sh" ;;
                $exitNumber) string::header "${YELLOW}" "\nTerminating program..."; sleep 1 ;;
                *) string::print "${YELLOW}" "Invalid choice.\n"; sleep 1 ;;
        esac
done

string::header "${YELLOW}" "Until the next time of serving you master."