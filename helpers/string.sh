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
