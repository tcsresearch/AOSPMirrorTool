#!/bin/env bash

# shellcheck source=/dev/null

# TODO: Assign today's date to $BACKUP_FILE.
#       Confirm $EXCLUDE_DIR exists.
EXCLUDE_DIR="AOSP_Source"
BACKUP_FILE="AOSPMirrorTool-OLD.tgz"

# Run Backup
# tar --exclude='./folder' --exclude='./upload/folder2' -zcvf /backup/filename.tgz .
# tar --exclude='$EXCLUDE_DIR'  -zcvf $BACKUP_FILE .
# Fix SC2016
tar --exclude="$EXCLUDE_DIR" -zcvf "$BACKUP_FILE" .
