#!/usr/bin/env bash
# =================================================================
# Utilitas Pemindaian & Konfigurasi Mount Disk Tambahan
# =================================================================

echo "=== Daftar Hard Disk & Partisi Tersedia ==="
lsblk -o NAME,SIZE,FSTYPE,TYPE,MOUNTPOINTS,UUID
echo ""
echo "Gunakan UUID disk untuk konfigurasi permanen pada /etc/fstab"
