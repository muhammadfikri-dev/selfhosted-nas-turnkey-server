# 🗄️ Server NAS Mandiri (Self-Hosted Network Attached Storage) Siap Pakai

[![Lisensi: MIT](https://img.shields.io/badge/Lisensi-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Deployment: Docker Compose](https://img.shields.io/badge/Deploy-Docker%20Compose-2496ED.svg?logo=docker&logoColor=white)](#)
[![Protokol: SMB %7C NFS %7C WebDAV](https://img.shields.io/badge/Protokol-SMB%20%7C%20NFS%20%7C%20WebDAV-orange.svg)](#)
[![Monitoring: S.M.A.R.T. Scrutiny](https://img.shields.io/badge/Drive%20Health-S.M.A.R.T.%20Scrutiny-brightgreen.svg)](#)
[![Sync: Syncthing P2P](https://img.shields.io/badge/Sync-Syncthing%20P2P-1E88E5.svg)](#)
[![Portofolio: Laksanasoft](https://img.shields.io/badge/Portofolio-Laksanasoft-purple.svg)](#)

Distribusi server penyimpanan data terpusat skala mandiri (**Self-Hosted NAS Server**) tingkat produksi berbasis **Docker Compose**. Mengintegrasikan antarmuka manajemen berkas web modern (*FileBrowser*), protokol berbagi file jaringan berkecepatan tinggi (*Samba SMB/CIFS, WebDAV*), sinkronisasi data antar-perangkat (*Syncthing*), backup terenkripsi otomatis (*Duplicati*), serta pemantauan kesehatan hard disk / SSD secara real-time (*Scrutiny S.M.A.R.T.*).

---

## 🏗️ Arsitektur Sistem & Layanan Terintegrasi

```
                                  [ KLIEN PENGGUNA ]
                     (Windows, macOS, Linux, Android, iOS, Smart TV)
                                         │
        ┌───────────────────┬────────────┴───────────┬───────────────────┐
        ▼                   ▼                        ▼                   ▼
 🌐 Web File Manager  📂 File Sharing LAN     🔄 Sinkronisasi P2P  🛡️ Backup Cloud
   (FileBrowser :8080)   (Samba SMB :445)        (Syncthing :8384)   (Duplicati :8200)
        │                   │                        │                   │
        └───────────────────┴────────────┬───────────┴───────────────────┘
                                         ▼
                       [ DOCKER STORAGE VIRTUAL ENGINE ]
                                         │
                        ┌────────────────┴────────────────┐
                        ▼                                 ▼
           📊 Monitoring Kesehatan Disk          💾 Storage Pool Array
             (Scrutiny S.M.A.R.T. :8088)           (HDD / NVMe / SSD Array)
                                                   (/mnt/storage/data)
```

---

## 📑 Rincian Layanan & Port Antarmuka

| Layanan | Deskripsi Fungsi | Port Default | Protokol / Akses |
|:---|:---|:---:|:---|
| **FileBrowser** | Antarmuka web pengelola file modern dengan drag-and-drop, streaming video, dan multi-user. | `8080` | Web HTTP |
| **Samba (SMB/CIFS)** | Berbagi file jaringan lokal berkecepatan tinggi untuk Windows Explorer, macOS Finder, & Linux. | `445, 139` | TCP / SMB |
| **Syncthing** | Sinkronisasi file otomatis terenkripsi *peer-to-peer* antara HP, Laptop, dan Server NAS tanpa batas kuota. | `8384, 22000` | Web UI & P2P Sync |
| **Scrutiny** | Dashboard pemantauan kesehatan hard disk/SSD S.M.A.R.T., suhu suhu operasional, dan prediksi kegagalan disk. | `8088` | Web UI & S.M.A.R.T. Daemon |
| **Duplicati** | Sistem backup terenkripsi otomatis ke penyimpanan lokal, Google Drive, OneDrive, S3, atau remote server. | `8200` | Web UI Backup |
| **WebDAV Server** | Akses remote file standar untuk aplikasi mobile, Joplin Notes, dan integrasi cloud storage pihak ketiga. | `8085` | WebDAV HTTP |

---

## ⚡ Fitur Unggulan Arsitektur

1. **Efisiensi Sumber Daya Tinggi:** Berjalan ringan pada berbagai jenis hardware (Mini PC, Komputer Bekas, Server Rack, hingga single-board computer).
2. **Fleksibilitas Sistem Berkas:** Kompatibel penuh dengan partisi `ext4`, `Btrfs`, `ZFS`, maupun `XFS`.
3. **Isolasi Izin File Aman:** Menjalankan seluruh kontainer menggunakan `PUID` dan `PGID` non-root untuk mencegah kerusakan hak akses (*permission conflict*).
4. **Proteksi & Redundansi Data:** Dilengkapi skrip pemeliharaan mandiri untuk pembuatan snapshot berkala dan backup otomatis di luar lokasi (*off-site disaster recovery*).

---

## 🚀 Panduan Instalasi & Deployment Cepat

### 1. Prasyarat Sistem
- Sistem Operasi: **Ubuntu Server 22.04/24.04 LTS**, Debian 12, Rocky Linux, atau Alpine Linux.
- Telah terpasang **Docker** dan **Docker Compose Plugin**:
  ```bash
  curl -fsSL https://get.docker.com | sh
  sudo usermod -aG docker $USER
  ```

### 2. Kloning Repositori
```bash
git clone https://github.com/muhammadfikri-dev/selfhosted-nas-turnkey-server.git
cd selfhosted-nas-turnkey-server
```

### 3. Konfigurasi Variabel Lingkungan
Salin template konfigurasi `.env.example`:
```bash
cp .env.example .env
nano .env
```
Sesuaikan direktori hard disk penyimpanan Anda (misal: `/mnt/storage/nas_data`).

### 4. Menjalankan Server NAS
Jalankan skrip instalasi interaktif:
```bash
chmod +x install.sh scripts/*.sh
./install.sh
```
Atau jalankan kontainer secara langsung menggunakan Docker Compose:
```bash
docker compose up -d
```

---

## 💻 Cara Mengakses Layanan NAS

Setelah kontainer berjalan, buka browser di komputer/laptop Anda:

- **Web File Manager:** `http://IP_SERVER:8080` *(Akun Default: admin / admin123)*
- **Dashboard S.M.A.R.T. Hard Disk:** `http://IP_SERVER:8088`
- **Dashboard P2P Sync (Syncthing):** `http://IP_SERVER:8384`
- **Dashboard Backup (Duplicati):** `http://IP_SERVER:8200`
- **Koneksi Jaringan Windows / Samba:**
  - Buka File Explorer di Windows, ketik pada address bar: `\IP_SERVER\data` atau `\IP_SERVER\public`
  - Masukkan kredensial Samba yang telah diatur di `.env`.

---

## 🛠️ Perawatan & Manajemen Penyimpanan

- **Memeriksa Status Layanan:** `docker compose ps`
- **Memantau Penggunaan Resource:** `docker stats`
- **Melihat Log Server:** `docker compose logs -f`
- **Menjalankan Backup Otomatis:** `./scripts/backup.sh`
- **Format / Mount Disk Tambahan:** `./scripts/storage-setup.sh`

---

## 📄 Lisensi
Didistribusikan di bawah lisensi open-source **MIT License**. Dikembangkan oleh **Muhammad Fikri** untuk **Portofolio Laksanasoft**.
