#!/bin/bash

# ============================================================
# AUTOMATED BACKUP SCRIPT
# ============================================================

# --- CONFIGURATION (change these to match your system) ---
SOURCE_DIR="$HOME/documents"          # Folder you want to back up
BACKUP_DIR="$HOME/backup-project/backups"  # Where to save backups
LOG_FILE="$HOME/backup-project/logs/backup.log"  # Diary file
MAX_BACKUPS=5                          # How many old backups to keep

# --- CREATE A TIMESTAMP (e.g. 20260227_100001) ---
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_NAME="backup_${TIMESTAMP}.tar.gz"

# --- LOGGING FUNCTION ---
log() {
    echo "✅ $1"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" >> "$LOG_FILE"
}

# --- START ---
log "Backup started at $(date '+%Y-%m-%d %H:%M:%S')"

# --- CHECK IF SOURCE FOLDER EXISTS ---
if [ ! -d "$SOURCE_DIR" ]; then
    echo "❌ ERROR: Source folder '$SOURCE_DIR' does not exist!"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] ERROR: Source folder not found." >> "$LOG_FILE"
    exit 1
fi

# --- COMPRESS THE FOLDER ---
log "Compressing $SOURCE_DIR..."

tar -czf "$BACKUP_DIR/$BACKUP_NAME" -C "$(dirname $SOURCE_DIR)" "$(basename $SOURCE_DIR)"

# --- CHECK IF COMPRESSION WORKED ---
if [ $? -eq 0 ]; then
    log "Backup saved → $BACKUP_DIR/$BACKUP_NAME"
else
    echo "❌ ERROR: Backup failed!"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] ERROR: tar command failed." >> "$LOG_FILE"
    exit 1
fi

# --- DELETE OLD BACKUPS (keep only last 5) ---
cd "$BACKUP_DIR"
BACKUP_COUNT=$(ls -1 backup_*.tar.gz 2>/dev/null | wc -l)

if [ "$BACKUP_COUNT" -gt "$MAX_BACKUPS" ]; then
    ls -1t backup_*.tar.gz | tail -n +$((MAX_BACKUPS + 1)) | xargs rm -f
    log "Old backups cleaned up (keeping last $MAX_BACKUPS only)"
fi

# --- DONE ---
log "Backup completed successfully!"
