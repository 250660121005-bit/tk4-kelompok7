# K-4 Perancangan Sistem Berkas dan Penyimpanan

Tugas Kelompok Sistem Operasi (USA-WP2260110), Kelas C, tema IoT dan Smart Farming.
Program Studi S1 Informatika, Fakultas Teknologi Informasi, Universitas Sebelas April.

**Kelompok 7**
- Ahmad Rivai Hidayatuloh (250660121005)
- Naufa Adawiyyah
- Putra Pebriana

## Kasus
Penyimpanan log sensor pada kartu SD: journaling, keausan flash, log rotation, dan root filesystem read-only.

## Lingkungan
- VM Ubuntu 26.04.1 LTS, kernel 7.0.0-43-generic, 2 vCPU, RAM 3,3 GiB (Oracle VirtualBox)
- Disk uji `/dev/sdb` 5 GB (disk virtual yang mewakili kartu SD): `sdb1` 2 GB ext4, `sdb2` 3 GB FAT32

## Isi repositori
| Berkas | Keterangan |
|---|---|
| `perintah-praktik.sh` | Ringkasan perintah praktik (dijalankan manual) |
| `sensor-log` | Konfigurasi logrotate (`/etc/logrotate.d/sensor-log`) |
| `fstab-usulan.txt` | Usulan `/etc/fstab` untuk rancangan penyimpanan (belum diuji di kartu SD fisik) |
| `sensor_log.csv` | Contoh log sensor simulasi |
| `screenshot/` | 15 tangkapan layar bukti praktik di VM, bernomor sesuai Gambar 5.1 sampai 5.15 di laporan |

## Ringkasan temuan
- ext4 memiliki jurnal 64 MiB (inode 8) dan izin akses Unix; FAT32 tidak memiliki keduanya dan membatasi label 11 karakter.
- logrotate mengubah log 1,3 KB menjadi arsip `.gz` 285 byte dan mengosongkan log aktif.
- Mode read-only menolak penulisan (`Read-only file system`) pada partisi data.
- Rekomendasi: boot FAT32 read-only, root ext4 read-only, data ext4 berjurnal dengan `noatime`, tmpfs untuk log sementara, dan rotasi log.

## Keterbatasan
Disk virtual tidak mewakili perilaku NAND, sehingga keausan flash tidak terukur. Mode read-only diuji pada partisi data, bukan pada `/`.
