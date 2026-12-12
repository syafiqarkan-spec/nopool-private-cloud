# NOPOOL Cloud: Private Cloud Storage Multi Tenant

Proyek PBL (Kelompok 6) untuk mengimplementasikan layanan penyimpanan berbasis NAS
dengan arsitektur multi tenant pada jaringan simulasi sekolah.

## Arsitektur singkat
- Server: OpenMediaVault 8, Docker (Nextcloud 35.0.2 dan MariaDB), data pada SSD eksternal 256 GB (ext4)
- Router: MikroTik hAP ac2 (RouterOS 6.44.4) dengan tiga segmen jaringan:
  manajemen 192.168.88.0/24, Tenant A 192.168.10.0/24, Tenant B 192.168.20.0/24
- Firewall 10 aturan: tenant hanya dapat mengakses Nextcloud di port 8080
- Team folder per group dengan kuota (Dewan Guru 15 GB, OSIS dan Ekstrakurikuler 25 GB, Tata Usaha 10 GB)
- Auto-start layanan setelah reboot (restart=always dan RequiresMountsFor)
- Backup database dan data, diverifikasi dengan hash SHA256

## Isi repository
- config/   : potongan konfigurasi (tanpa kredensial)
- scripts/  : prosedur backup
- docs/     : diagram arsitektur dan alur integrasi
- results/  : ringkasan hasil pengujian

## Catatan
Repository ini tidak memuat kode aplikasi karena menggunakan Nextcloud sebagai layanan jadi.
Seluruh kredensial (password, token, kunci Wi-Fi) sengaja tidak disertakan.

## Anggota
- Bias Seftian Saputra (2407421026)
- Syafiq Arkan Fauzi (2407421017)
