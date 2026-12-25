#!/bin/env bash

# shellcheck source=/dev/null

#################################################################
# File Loader Utility (FLU) v2 #						                		#
#################################################################

load_file() {
# includes fixes from Google AI.
    local GREEN='\033[0;32m'
    local RED='\033[0;31m'
    local NC='\033[0m'

    # 1. Check if an argument was provided
    if [ -z "$1" ]; then
        printf '%b[ NOT OK ]%b No file specified.\n' "$RED" "$NC" >&2
        return 1
    fi

    # 2. Check if the file physically exists
    if [ ! -f "$1" ]; then
        printf '%b[ NOT OK ]%b File does not exist: %s\n' "$RED" "$NC" "$1" >&2
        return 1
    fi

    # 3. Source in the current shell while capturing stderr
    local ERR_FILE
    ERR_FILE=$(mktemp)

    # shellcheck source=/dev/null
    if source "$1" 2>"$ERR_FILE"; then
        rm -f "$ERR_FILE"
        printf '%s: %b[ OK ]%b\n' "$1" "$GREEN" "$NC"
    else
        local ERR_MSG
        ERR_MSG=$(<"$ERR_FILE")
        rm -f "$ERR_FILE"
        printf '%s: %b[ NOT OK ]%b System error: %s\n' "$1" "$RED" "$NC" "$ERR_MSG" >&2
        return 1
    fi
}


function FileLoaderUtility() {
  load_file "$@"
}

function flu() {
  load_file "$@"
}


# Call Our Function
 # load_file "$@"
