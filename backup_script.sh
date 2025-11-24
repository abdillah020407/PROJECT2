#!/bin/bash

# Direktori sumber file yang akan dibackup
SOURCE_DIR="/home/project_backup/source_file"

# Direktori tujuan backup
BACKUP_DIR="/home/project_backup/backup_file"

TIMESTAMP=$(date +'%Y%m%d_%H%M%S')
DEST_DIR="$BACKUP_DIR/backup_$TIMESTAMP"
LOG_FILE="$BACKUP_DIR/backup.log"
FILE_CRITERIA="*.txt"

mkdir -P "$DEST_DIR"

echo "BACKUP dimulai pada $(data)" >> "$LOG_FILE"

# Cari file .pdf atau .txt yang dimodifikasi 7 hari terakhir
find "$SOURCE_DIR" -name "$FILE_CRITERIA" -mtime -$DAYS -exec cp {} "$DEST_DIR"\;

# Jika tidak ada file yang memenuhi kriteria, tulis log dan keluar
if [ -z "$FILES_TO_BACKUP" ]; then
    echo "$TIMESTAMP - Tidak ditemukan file yang memenuhi kriteria backup." >> "$LOG_FILE"
    echo "Backup gagal: tidak ada file yang sesuai kriteria."
    exit 1
fi

# Membuat file backup terkompresi (tar.gz) dari file hasil pencarian
tar -czf "$BACKUP_DIR/$BACKUP_FILE" $FILES_TO_BACKUP

# Mengecek hasil perintah tar, tulis log dan notifikasi
if [ $? -eq 0 ]; then
    echo "$TIMESTAMP - Backup berhasil: $BACKUP_FILE dibuat." >> "$LOG_FILE"
    echo "Backup berhasil: $BACKUP_FILE"
else
    echo "$TIMESTAMP - Backup gagal." >> "$LOG_FILE"
    echo "Backup gagal."
    exit 1
fi


### c.
