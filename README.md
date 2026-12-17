# PETUNJUK PENGGUNAAN
## AUTOMATED NETWORK BACKUP

### 1. Tujuan

Script ini digunakan untuk melakukan pencadangan (backup) data secara otomatis dari komputer lokal ke media penyimpanan jaringan (Network Share/NAS/Server).

Proses pencadangan menggunakan ROBOCOPY, yaitu utilitas bawaan Windows yang dirancang untuk menyalin file dan direktori secara andal, termasuk melalui jaringan lokal.

### 2. Konfigurasi Backup

Konfigurasi berikut dapat disesuaikan dengan kebutuhan masing-masing pengguna:

| Komponen | Keterangan |
|---|---|
| Folder sumber | Direktori data yang akan dicadangkan |
| Folder tujuan | Direktori penyimpanan hasil backup |
| Folder log | Direktori penyimpanan catatan backup |
| File log | Berkas riwayat proses pencadangan |
| Metode backup | Incremental Copy |
| Media penyimpanan | Network Share / NAS / Server |
| Mesin penyalinan | ROBOCOPY |

### 3. Konfigurasi Universal

Bagian ini digunakan untuk menyesuaikan script dengan kebutuhan pencadangan yang berbeda. Pengguna cukup mengubah nilai variabel konfigurasi sesuai lokasi sumber dan tujuan.

**Contoh konfigurasi:**

```bat
@echo off
title AUTOMATED NETWORK BACKUP

:: ==========================================
:: KONFIGURASI BACKUP
:: ==========================================

set "SOURCE=X:\FOLDER" (ganti dengan source data yang ingin dipindah contoh: D:\Data)
set "DEST=\\SERVER\SHARE\FOLDER" (ganti dengan alamat ip yang anda tetapkan)
set "LOGDIR=\\SERVER\SHARE\Log" (ganti dengan alamat ip yang anda tetapkan contoh: \\192.168.1.250\backup\Data)
set "LOGFILE=%LOGDIR%\backup.log"

:: ==========================================
:: PEMBUATAN DIREKTORI OTOMATIS
:: ==========================================

if not exist "%DEST%\" mkdir "%DEST%"
if not exist "%LOGDIR%\" mkdir "%LOGDIR%"

:: ==========================================
:: PROSES BACKUP
:: ==========================================

robocopy "%SOURCE%" "%DEST%" /E /XO /Z /J /R:3 /W:5 /MT:8 /COPY:DAT /DCOPY:DAT /NP /TEE /LOG+:"%LOGFILE%"

exit /b
```

**Keterangan variabel konfigurasi:**

| Variabel | Fungsi |
|---|---|
| `SOURCE` | Menentukan direktori sumber data. |
| `DEST` | Menentukan direktori tujuan backup. |
| `LOGDIR` | Menentukan direktori penyimpanan log. |
| `LOGFILE` | Menentukan nama dan lokasi file log. |

**Ketentuan konfigurasi:**

- Gunakan path absolut untuk folder sumber dan tujuan.
- Untuk penyimpanan jaringan, gunakan format UNC (`\\SERVER\SHARE\FOLDER`).
- Pastikan folder sumber tersedia sebelum backup dijalankan.
- Folder tujuan dan folder log dapat dibuat secara otomatis.
- Gunakan nama file log yang berbeda untuk setiap pekerjaan backup agar riwayat tidak tercampur.
- Hindari menjadikan folder tujuan sebagai subfolder dari folder sumber.

### 4. Cara Penggunaan

1. Pastikan komputer dalam keadaan menyala dan terhubung ke jaringan.
2. Pastikan server atau media penyimpanan tujuan dapat diakses.
3. Pastikan folder sumber tersedia dan dapat dibaca.
4. Sesuaikan konfigurasi pada file BAT apabila diperlukan.
5. Jalankan file BAT dengan klik dua kali.
6. Tunggu hingga proses pencadangan selesai.
7. Periksa hasil backup pada direktori tujuan.
8. Periksa file log untuk mengetahui riwayat dan hasil proses pencadangan.

### 5. Mekanisme Backup

Script menggunakan ROBOCOPY dengan sejumlah parameter untuk mengatur proses pencadangan:

- `/E`: Menyalin seluruh subfolder, termasuk folder kosong.
- `/XO`: Melewati file sumber yang lebih lama daripada file tujuan.
- `/Z`: Menggunakan mode restartable untuk membantu melanjutkan penyalinan setelah gangguan.
- `/J`: Menggunakan unbuffered I/O untuk penyalinan file.
- `/R:3`: Mengulang penyalinan maksimal 3 kali jika terjadi kegagalan.
- `/W:5`: Menunggu 5 detik sebelum mencoba kembali.
- `/MT:8`: Menggunakan 8 thread untuk proses penyalinan.
- `/COPY:DAT`: Mempertahankan data, atribut, dan timestamp file.
- `/DCOPY:DAT`: Mempertahankan data, atribut, dan timestamp direktori.
- `/NP`: Menonaktifkan tampilan persentase progres.
- `/TEE`: Menampilkan proses pada terminal sekaligus memungkinkan pencatatan ke file log.

### 6. Pembuatan Direktori Otomatis

Script dapat dikonfigurasi untuk membuat direktori tujuan dan direktori log secara otomatis apabila belum tersedia.

Dengan demikian, pengguna tidak perlu membuat struktur folder penyimpanan secara manual sebelum menjalankan proses backup.

### 7. Ketentuan Penggunaan

- Komputer harus terhubung ke jaringan yang dapat mengakses lokasi penyimpanan tujuan.
- Server atau media penyimpanan harus dalam kondisi aktif.
- Akun Windows harus memiliki izin membaca data sumber dan menulis data ke lokasi tujuan.
- Pastikan kapasitas penyimpanan tujuan mencukupi.
- Hindari mengubah konfigurasi direktori tanpa memperbarui script.
- Jangan menjalankan beberapa proses backup pada direktori tujuan yang sama secara bersamaan.
- Pastikan file log dapat ditulis dan diakses oleh akun yang menjalankan script.

### 8. Pemeriksaan Hasil Backup

Setelah proses pencadangan selesai, lakukan pemeriksaan berikut:

1. Periksa informasi proses yang ditampilkan pada terminal.
2. Pastikan file dan direktori telah tersalin ke lokasi tujuan.
3. Periksa file log untuk mengetahui hasil proses pencadangan.
4. Perhatikan informasi file yang gagal disalin atau mengalami kesalahan.
5. Lakukan pemeriksaan berkala terhadap integritas data hasil backup.

### 9. Catatan Penting

Script ini menggunakan metode Incremental Copy, yaitu menyalin file baru dan file yang mengalami perubahan berdasarkan perbandingan waktu modifikasi.

Karakteristik metode ini:

- File baru akan disalin ke lokasi tujuan.
- File yang lebih baru pada sumber akan diperbarui di tujuan.
- File sumber yang lebih lama daripada file tujuan akan dilewati.
- File yang hanya terdapat pada tujuan tidak otomatis dihapus.
- Backup tidak menghapus atau membersihkan riwayat data secara otomatis.

Metode ini bukan pengganti backup bertingkat (versioned backup). Untuk perlindungan data yang lebih baik, disarankan menyediakan salinan cadangan tambahan pada media penyimpanan terpisah.

---

**Nama Sistem:** AUTOMATED NETWORK BACKUP  
**Metode:** Incremental Copy  
**Mesin Penyalinan:** ROBOCOPY  
**Platform:** Microsoft Windows  
**Media Penyimpanan:** Local Storage / Network Share / NAS / Server  
**Pengoperasian:** Batch Script (.BAT)  
**Konfigurasi:** Universal dan dapat disesuaikan  
**Status:** Siap digunakan dan dapat dikonfigurasi sesuai kebutuhan.
