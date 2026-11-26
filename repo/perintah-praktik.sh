#!/bin/bash
# Ringkasan perintah praktik K-4 (dijalankan manual satu per satu di VM, bukan sebagai skrip otomatis).
# Disk uji: /dev/sdb (5 GB). Pastikan perangkat benar sebelum memformat.

# 1. Partisi (contoh urutan; sesuaikan dengan yang dipakai)
sudo parted /dev/sdb --script mklabel gpt
sudo parted /dev/sdb --script mkpart SENSOR_EXT4 ext4 1MiB 2GiB
sudo parted /dev/sdb --script mkpart SENS_FAT32 fat32 2GiB 100%

# 2. File system
sudo mkfs.ext4 -L SENSOR_EXT4 /dev/sdb1
sudo mkfs.vfat -F 32 -n SENS_FAT32 /dev/sdb2      # label FAT maks. 11 karakter

# 3. Mount
sudo mkdir -p /mnt/sensor_ext4 /mnt/sensor_fat32
sudo mount /dev/sdb1 /mnt/sensor_ext4
sudo mount /dev/sdb2 /mnt/sensor_fat32
df -hT

# 4. Cek jurnal ext4
sudo tune2fs -l /dev/sdb1 | grep -i journal

# 5. Log rotation (konfigurasi: lihat berkas sensor-log)
sudo cp sensor-log /etc/logrotate.d/sensor-log
sudo logrotate -d /etc/logrotate.d/sensor-log     # dry-run
sudo logrotate -f /etc/logrotate.d/sensor-log     # rotasi nyata

# 6. Uji read-only
sudo mount -o remount,ro /mnt/sensor_ext4
sudo touch /mnt/sensor_ext4/test_readonly.txt     # harus gagal
sudo mount -o remount,rw /mnt/sensor_ext4
