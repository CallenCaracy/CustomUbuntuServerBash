#!/bin/bash

programDIR="$(cd "$(dirname "$0")/.." && pwd)"
source "$programDIR/helpers/colors.sh"
source "$programDIR/helpers/string.sh"

OPTIONS=(
        "Start"
        "Status"
        "Stop"
        "Enable"
        "Disable"
)

exitNumber=$(( ${#OPTIONS[@]} + 1 ))

string::asciiArtPrint
string::header "$CYAN" "Welcome to Loki Main Control"

until [[ "$choice" == "$exitNumber" ]]; do
        for i in "${!OPTIONS[@]}"; do
                name="${OPTIONS[$i]}"

                if systemctl is-active --quiet loki 2>/dev/null; then
                        statusTag="${GREEN}[RUNNING]${RESET}"
                else
                        statusTag="${RED}[STOPPED]${RESET}"
                fi

                string::serviceStatus "$CYAN" "$(( i + 1 ))" "$name" "$statusTag"
        done
        string::serviceStatus "$CYAN" "$exitNumber" "Close program" ""

        read -p "What do you reckon: " choice

        case $choice in
                1)
                        sudo systemctl start loki
                        string::print "$GREEN" "Loki start requested.\n"
                        ;;
                2)
                        if systemctl is-active --quiet loki 2>/dev/null; then
                                string::print "$GREEN" "Loki is running."
                        else
                                string::print "$RED" "Loki is stopped."
                        fi
                        ;;
                3)
                        sudo systemctl stop loki
                        string::print "$YELLOW" "Loki stop requested.\n"
                        ;;
                4)
                        sudo systemctl enable loki
                        string::print "$GREEN" "Loki enable requested.\n"
                        ;;
                5)
                        sudo systemctl disable loki
                        string::print "$YELLOW" "Loki disable requested.\n"
                        ;;
                "$exitNumber")
                        string::header "$YELLOW" "Terminating Loki control..."
                        sleep 1
                        ;;
                *)
                        string::print "$YELLOW" "Invalid choice.\n"
                        sleep 1
                        ;;
        esac
done

string::header "$YELLOW" "Loki Main Control Closed."