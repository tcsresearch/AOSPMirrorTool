#!/bin/env bash

EXCLUDE_DIR="AOSP_Source"
BACKUP_FILE="AOSPMirrorTool-OLD.tgz"

# Run Backup
# tar --exclude='./folder' --exclude='./upload/folder2' -zcvf /backup/filename.tgz .
tar --exclude='$EXCLUDE_DIR'  -zcvf $BACKUP_FILE .
