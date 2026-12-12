# Prosedur Backup dan Verifikasi

Dijalankan di server (SSH). Tidak ada password yang ditulis di sini: password database dibaca
dari variabel lingkungan di dalam kontainer MariaDB.

1. Aktifkan maintenance mode:

       docker exec -u www-data pbl-nextcloud php occ maintenance:mode --on

2. Siapkan folder dan penanda waktu:

       mkdir -p /root/backup
       TGL=$(date +%Y%m%d-%H%M)

3. Dump database:

       docker exec pbl-mariadb sh -c 'mariadb-dump -uroot -p"$MARIADB_ROOT_PASSWORD" --all-databases --single-transaction' > /root/backup/db-$TGL.sql

4. Arsipkan folder Nextcloud (lokasi data pada SSD):

       tar -czf /root/backup/nextcloud-$TGL.tar.gz -C /srv/dev-disk-by-uuid-<UUID-SSD>/pbl nextcloud

5. Catat hash:

       sha256sum /root/backup/db-$TGL.sql /root/backup/nextcloud-$TGL.tar.gz

6. Matikan maintenance mode:

       docker exec -u www-data pbl-nextcloud php occ maintenance:mode --off

7. Salin ke laptop admin dengan pembatas kecepatan (PowerShell), lalu bandingkan hash:

       scp -l 40000 root@192.168.88.253:/root/backup/nextcloud-<TGL>.tar.gz $env:USERPROFILE\Documents\backup-nopool\
       Get-FileHash $env:USERPROFILE\Documents\backup-nopool\nextcloud-<TGL>.tar.gz -Algorithm SHA256

Catatan: tanpa pembatas kecepatan, transfer sempat terputus (24% dan 3%) karena adaptor LAN USB dan SSD
berbagi satu hub USB. Hasil backup tervalidasi: hash server dan laptop identik.
