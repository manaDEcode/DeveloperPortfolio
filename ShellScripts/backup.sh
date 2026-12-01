#!/bin/bash
# Author: Mana Singh
# Description: Creates a timestamped .tar.gz backup of a folder

if [ $# -eq 0 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "Error: folder '$1' does not exist."
    exit 1
fi

SRC=$(realpath "$1")
DEST="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$DEST"

TS=$(date +%Y-%m-%d_%H-%M-%S)
FILE="backup_$TS.tar.gz"

if tar -czf "$DEST/$FILE" -C "$(dirname "$SRC")" "$(basename "$SRC")"; then
    SIZE=$(du -h "$DEST/$FILE" | cut -f1)
    echo "Backup successful: $FILE (size: $SIZE)"
    echo "$TS - SUCCESS - $FILE ($SIZE)" >> "$DEST/backup.log"
else
    echo "Backup failed."
    echo "$TS - FAILED - $SRC" >> "$DEST/backup.log"
    exit 1
fi
