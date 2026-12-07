#!/bin/bash

# We can use journalctl, service commands, and other logs for the data source

logger::info() {
    local message="$1"
    local timestamp=$(date +"%Y-%m-%d %H:%M:%S")

    printf " %s  [%bINFO%b]  %b%s%b" "$timestamp" "${CYAN}" "${RESET}" "${CYAN}" "$message" "${RESET}"
}

logger::good() {
    local message="$1"
    local timestamp=$(date +"%Y-%m-%d %H:%M:%S")

    printf " %s  [%bGOOD%b]  %b%s%b" "$timestamp" "${GREEN}" "${RESET}" "${GREEN}" "$message" "${RESET}"
}

logger::warn() {
    local message="$1"
    local timestamp=$(date +"%Y-%m-%d %H:%M:%S")

    printf " %s  [%bWARN%b]  %b%s%b" "$timestamp" "${YELLOW}" "${RESET}" "${YELLOW}" "$message" "${RESET}"
}

logger::error() {
    local message="$1"
    local timestamp=$(date +"%Y-%m-%d %H:%M:%S")

    printf " %s  [%bERROR%b] %b%s%b" "$timestamp" "${RED}" "${RESET}" "${RED}" "$message" "${RESET}"
}

