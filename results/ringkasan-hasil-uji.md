# Ringkasan Hasil Uji

File uji: uji166.zip (174.063.616 byte, sekitar 166 MB), kecuali L1 (100 MB).
Throughput gabungan = jumlah akun x ukuran file x 8 / waktu upload terlama.
Jalur uji: Wi-Fi 2,4 GHz melalui access point TP-Link (batas utama throughput).

## Uji jarak (HP, sebelum segmentasi)

| Jarak | Upload | Download | Packet loss |
|---|---|---|---|
| 1 m (3 percobaan) | 59 sampai 209 detik (sekitar 6 sampai 22 Mbps) | 43 sampai 71 detik | 0,39 sampai 0,87% |
| 5 m | 114 detik (sekitar 11,7 Mbps) | 55,7 detik | 0% |
| 10 m | sekitar 20 menit (sekitar 1,1 Mbps) | sekitar 5 menit | 0,60% (delay maksimum 2.856 ms) |

## Uji beban (jumlah akun mengunggah bersamaan)

| Skenario | Akun | Upload terlama | Throughput gabungan | Packet loss | CPU rata-rata / puncak | RAM maks |
|---|---|---|---|---|---|---|
| L1 sebelum segmentasi (file 100 MB)* | 1 | sekitar 127 detik* | sekitar 6,6 Mbps* | tidak terekam | sekitar 26% / 74% | sekitar 1,11 GB |
| L3 sebelum, percobaan 1 | 8 | 322,4 detik | 34,6 Mbps | 10,6% | 13,9% / 56% | 1,12 GB |
| L3 sebelum, percobaan 2 | 8 | 339,1 detik | 32,8 Mbps | 6,0% | 15,9% / 100% | 1,07 GB |
| L3 sesudah segmentasi | 8 | 279,7 detik | 39,8 Mbps | 7% | 35,3% / 100% | 0,99 GB |
| L4 sesudah segmentasi | 16 | 472,5 detik | 47,2 Mbps | 5% | 42,5% / 100% | 1,03 GB |

* Waktu upload dan throughput L1 diperkirakan dari jendela aktivitas pada log pemantauan server.
L4 hanya diuji sesudah segmentasi, sehingga tidak ada pembanding sebelum segmentasi.
Semua 16 file pada L4 tiba utuh. Jitter tidak diukur. Hasil iPerf3 TCP (sebelum segmentasi): sekitar 50 Mbps.

Hasil L2 (2 akun) dan data lengkap lainnya ada pada laporan akhir (Tabel 5.4.2).
