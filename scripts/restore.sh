#!/usr/bin/env bash
# =================================================================
# Skrip Pemulihan (Disaster Recovery) Konfigurasi NAS
# =================================================================

if [ -z "$1" ]; then
    echo "Penggunaan: ./scripts/restore.sh <file_backup.tar.gz>"
    exit 1
fi

echo "[*] Menghentikan kontainer NAS..."
docker compose down

echo "[*] Memulihkan konfigurasi dari $1..."
tar -xzf "$1"

echo "[*] Menjalankan kembali layanan NAS..."
docker compose up -d

echo "[+] Pemulihan selesai!"
