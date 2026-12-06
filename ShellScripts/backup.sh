
#!/bin/bash

# Folder Backup Script

if [ -z "$1" ]; then
    echo "Usage: ./ShellScripts/backup.sh <folder>"
    exit 1
fi

SOURCE="$1"

if [ ! -d "$SOURCE" ]; then
    echo "Error: Folder does not exist!"
    exit 1
fi

FOLDER_NAME=$(basename "$SOURCE")
TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)

BACKUP_DIR="../DeveloperPortfolio_Backups"

mkdir -p "$BACKUP_DIR"

BACKUP_FILE="$BACKUP_DIR/${FOLDER_NAME}_${TIMESTAMP}.tar.gz"

tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE")" "$FOLDER_NAME"

if [ $? -eq 0 ]; then
    echo "Backup created successfully!"
    echo "Backup file: $BACKUP_FILE"
    echo "Backup size:"
    du -h "$BACKUP_FILE"
else
    echo "Backup failed!"
    exit 1
fi
