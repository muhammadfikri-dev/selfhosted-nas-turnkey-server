#!/usr/bin/env bash
# =================================================================
# Skrip Otomasi Instalasi Server NAS Mandiri Siap Pakai
# Author: Muhammad Fikri (Laksanasoft)
# =================================================================

set -e

echo "========================================================"
echo "   🗄️  Instalasi Server NAS Mandiri (Laksanasoft)       "
echo "========================================================"

# 1. Buat Direktori Penyimpanan & Konfigurasi
echo "[1/4] Menyiapkan struktur direktori data dan konfigurasi..."
mkdir -p data/public config/filebrowser config/samba config/syncthing config/scrutiny config/duplicati backups

# 2. Inisialisasi Database FileBrowser jika belum ada
if [ ! -f "config/filebrowser/database.db" ]; then
    touch config/filebrowser/database.db
fi

# 3. Salin Konfigurasi Environment jika belum ada
if [ ! -f ".env" ]; then
    echo "[2/4] Menyalin template variabel lingkungan .env..."
    cp .env.example .env
fi

# 4. Atur Izin File
echo "[3/4] Mengatur hak akses folder..."
chmod -R 775 data backups
chmod +x scripts/*.sh

# 5. Jalankan Kontainer
echo "[4/4] Menjalankan layanan kontainer NAS..."
docker compose up -d

echo ""
echo "========================================================"
echo "🎉 Server NAS Mandiri Berhasil Dijalankan!"
echo "========================================================"
echo "Akses Layanan:"
echo " - Web File Manager : http://$(hostname -I | awk '{print $1}'):8080"
echo " - Health Monitor   : http://$(hostname -I | awk '{print $1}'):8088"
echo " - Syncthing Sync   : http://$(hostname -I | awk '{print $1}'):8384"
echo " - Backup Duplicati : http://$(hostname -I | awk '{print $1}'):8200"
echo " - Samba Share      : smb://$(hostname -I | awk '{print $1}')/Storage"
echo "========================================================"
