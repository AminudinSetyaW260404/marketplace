# Baseline Kepatuhan Privasi & Keamanan Data (UU PDP)
## Aplikasi Mobile "Marketplace Mahasiswa"

1. **Klasifikasi Data yang Dikelola:**
   - **Data Publik Terbatas:** Nama tampilan, status verifikasi NIM, skor rating, dan listing barang bekas.
   - **Data Pribadi Terproteksi:** NIM lengkap, alamat email kampus, nomor WhatsApp/telepon, dan alamat kos (hanya digunakan untuk verifikasi internal dan koordinasi transaksi yang telah disepakati).
2. **Prinsip Minimisasi Data (PRV-02):**
   - Titik temu transaksi Cash on Delivery (COD) diarahkan ke area publik di dalam lingkungan kampus, bukan alamat tempat tinggal pribadi pengguna.
3. **Konfigurasi Keamanan Perangkat & Aplikasi:**
   - `allowBackup="false"` diterapkan pada konfigurasi Android untuk mencegah ekstraksi data aplikasi melalui ADB backup.
   - Tidak ada integrasi SDK pelacak pihak ketiga (*zero third-party tracking SDK*).