#!/bin/env bash

# shellcheck source=/dev/null

# TODO: Assign today's date to $BACKUP_FILE.
#       Confirm $EXCLUDE_DIR exists.

############################################################################################
# Define File / Folder Configuration #                                                     #
############################################################################################

COLORS_FILE="Colors2.conf"
EXCLUDE_DIR="AOSP_Source"
BACKUP_DIR="_Backups"
BACKUP_FILE="AOSPMirrorTool-$Today.tgz"

############################################################################################
# Define Date Configuration #                                                              #
############################################################################################

# The + symbol tells the date command to expect a custom format string:
# • %A: Full weekday name (e.g., Saturday)
# • %a: Abbreviated weekday name (e.g., Sat)
# • %d: Day of the month, zero-padded (e.g., 24)
# • %B: Full month name (e.g., October)
# • %Y: Four-digit year (e.g., 2026)
# • @: Literal symbol embedded into the text
# • %T: Full 24-hour time format shortcut for %H:%M:%S (e.g., 04:46:12

function SetTodayVar() {
 Today=$(date +"%a %b %d %Y @ %I:%M %p")
 export Today
}

############################################################################################
# Sanity Checker - Colors File #                                                           #
############################################################################################

function SanityChecker_ColorsFile() {
# Check if the file exists and is a regular file
    if [ -f "$COLORS_FILE" ]; then
        echo "Sourcing '$COLORS_FILE': [OK]. "
        source "$COLORS_FILE"
    else
        echo "ERROR: File '$COLORS_FILE' does not exist."
        return 1
    fi
}

############################################################################################
# Sanity Checker - Backup Dir #                                                            #
############################################################################################

function SanityChecker_BackupDir() {
# Check if the file exists and is a regular file
    if [ ! -f "$BACKUP_DIR" ]; then
        echo "WARNING: File '$BACKUP_DIR' does not exist - Creating it..."
        mkdir -p "$BACKUP_DIR"
}

############################################################################################
# Sanity Checker - Exclude Dir #                                                           #
############################################################################################

function SanityChecker_ExcludeDir() {
# Check if the file exists and is a regular file
    if [ ! -f "$EXCLUDE_DIR" ]; then
        echo "WARNING: File '$EXCLUDE_DIR' does not exist - Creating it..."
        mkdir -p "$EXCLUDE_DIR"
}

############################################################################################
# Perform Backup #                                                                         #
############################################################################################
# Run Backup
# tar --exclude='./folder' --exclude='./upload/folder2' -zcvf /backup/filename.tgz .
# tar --exclude='$EXCLUDE_DIR'  -zcvf $BACKUP_FILE .
# Fix SC2016
function PerformBackup() {
 tar --exclude="$EXCLUDE_DIR" -zcvf "$BACKUP_FILE" .
}

############################################################################################
# Main Program #                                                                           #
############################################################################################

SanityChecker_ColorsFile
SanityChecker_BackupDir

SetTodayVar

PerformBackup
