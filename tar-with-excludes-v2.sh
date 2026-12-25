#!/bin/env bash

# shellcheck source=/dev/null

# TODO: Assign today's date to $BACKUP_FILE.
#       Confirm $EXCLUDE_DIR exists.
EXCLUDE_DIR="AOSP_Source"
BACKUP_DIR="_Backups"
BACKUP_FILE="AOSPMirrorTool-OLD.tgz"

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

Today=$(date +"%a %b %d %Y @ %I:%M %p")
 
export Today

############################################################################################
# Main Program #                                                                           #
############################################################################################
# Run Backup
# tar --exclude='./folder' --exclude='./upload/folder2' -zcvf /backup/filename.tgz .
# tar --exclude='$EXCLUDE_DIR'  -zcvf $BACKUP_FILE .
# Fix SC2016
tar --exclude="$EXCLUDE_DIR" -zcvf "$BACKUP_FILE" .
