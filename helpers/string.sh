#!/bin/bash

string::asciiArtPrint() {
echo -e "${BLUE}"
cat << "EOF"

        ██╗      █████╗ ██████╗ ██╗  ██╗
        ██║     ██╔══██╗██╔══██╗██║ ██╔╝
        ██║     ███████║██████╔╝█████╔╝
        ██║     ██╔══██║██╔══██╗██╔═██╗
        ███████╗██║  ██║██║  ██║██║  ██╗
        ╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═╝

EOF
echo -e "${RESET}"
}

string::print() {
        local color="$1"
        local text="$2"

        echo -e "${color}${text}${RESET}"
}

string::header() {
        local color="$1"
        local text="$2"

        echo -e "${BOLD}${color}${text}${RESET}"
}

string::serviceStatus() {
        local color="$1"
        local number="$2"
        local name="$3"
        local status="$4"

        printf " [%b%2d%b] %-54b %b\n" "$color" "$number" "$RESET" "$name" "$status"
}

string::progressBar() {
        local label="$1"
        local percent="$2"
        local width="${3:-30}"

        if (( percent < 0 )); then percent=0; fi
        if (( percent > 100)); then percent=100; fi

        local filled=$((percent * width / 100))
        local empty=$((width - filled))
        local bar=""

        printf -v bar '%*s' "$filled" ''
        bar=${bar// /█}

        local remaining=""
        printf -v remaining '%*s' "$empty" ''
        remaining=${remaining// /░}

        printf "%-9s [%b%s%s%b] %3d%%\n" "$label" "$CYAN" "$bar" "$remaining" "$RESET" "$percent"
}

string::serviceDistribution() {
        local active="$1"
        local inactive="$2"
        local total=$((active + inactive))

        if (( total == 0)); then
                local activePercent=0
                local inactivePercent=0
        else
                local activePercent=$((active * 100 / total))
                local inactivePercent=$((100 - activePercent))
        fi

        printf "${BOLD}SERVICE DISTRIBUTION${RESET}\n\n"
        string::progressBar "Active" "$activePercent"
        string::progressBar "Inactive" "$inactivePercent"
}

string::kpis() {
        local active="$1"
        local inactive="$2"
        local running_label="RUNNING"
        local stopped_label="STOPPED"

        printf "┌──────────────┐ ┌──────────────┐\n"
        printf "│ %-12s │ │ %-12s │\n" "$running_label" "$stopped_label"
        printf "│ %12d │ │ %12d │\n" "$active" "$inactive"
        printf "└──────────────┘ └──────────────┘\n"
}

string::resourceMonitor() {
        local cpuPercent="$1"
        local ramPercent="$2"
        local diskPercent="$3"

        printf "${BOLD}RESOURCE MONITOR${RESET}\n\n"
        string::progressBar "CPU" "$cpuPercent"
        string::progressBar "RAM" "$ramPercent"
        string::progressBar "Disk" "$diskPercent"
}

string::dashboard() {
        local active="$1"
        local inactive="$2"
        local cpuPercent="$3"
        local ramPercent="$4"
        local diskPercent="$5"

        clear
        echo -e "${BOLD}${CYAN}SERVER ANALYTICS DASHBOARD${RESET}"
        printf "${CYAN}%s${RESET}\n\n" "────────────────────────────────────────────────────────"

        string::kpis "$active" "$inactive"
        printf "\n"
        string::serviceDistribution "$active" "$inactive"
        printf "\n"
        string::resourceMonitor "$cpuPercent" "$ramPercent" "$diskPercent"
}


string::getCpuUsage() {
        local _label firstUser firstNice firstSystem firstIdle firstIowait firstIrq firstSoftirq firstSteal
        read -r _label firstUser firstNice firstSystem firstIdle firstIowait firstIrq firstSoftirq firstSteal _ < /proc/stat

        local firstIdleTime=$((firstIdle + firstIowait))
        local firstTotal=$((firstUser + firstNice + firstSystem + firstIdle + firstIowait + firstIrq + firstSoftirq + firstSteal))

        sleep 0.5

        local secondUser secondNice secondSystem secondIdle secondIowait secondIrq secondSoftirq secondSteal
        read -r _label secondUser secondNice secondSystem secondIdle secondIowait secondIrq secondSoftirq secondSteal _ < /proc/stat

        local secondIdleTime=$((secondIdle + secondIowait))
        local secondTotal=$((secondUser + secondNice + secondSystem + secondIdle + secondIowait + secondIrq + secondSoftirq + secondSteal))

        local totalDelta=$((secondTotal - firstTotal))
        local idleDelta=$((secondIdleTime - firstIdleTime))

        if (( totalDelta == 0)); then
                echo 0
        else
                echo $(((totalDelta - idleDelta) * 100 / totalDelta))
        fi
}

string::getRamUsage() {
        free | awk '/^Mem:/ { if ($2 > 0) printf "%d", ($3 * 100 / $2); else printf "0" }'
}

string::getDiskUsage() {
        df -P / | awk 'NR == 2 { gsub(/%/, "", $5); print $5 }'
}


# RESOURCE MONITOR
# CPU   ▁▂▃▅▆▃▂▇█▅  78%
# RAM   ▃▃▄▅▅▆▆▆▇▇  82%
# NET   ▁▂▁▃▅▂▄▆▃▅  45%
# Soon how do we do that