#!/usr/bin/env bash
# =================================================================
# Skrip Backup Otomatis Konfigurasi & Snapshot NAS
# =================================================================

BACKUP_DIR="./backups"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_FILE="${BACKUP_DIR}/nas_config_backup_${TIMESTAMP}.tar.gz"

echo "[*] Membuat arsip backup konfigurasi NAS..."
mkdir -p "${BACKUP_DIR}"
tar -czf "${BACKUP_FILE}" config/ .env

echo "[+] Backup berhasil dibuat: ${BACKUP_FILE} ($(du -h "${BACKUP_FILE}" | cut -f1))"
