# User Stories & Acceptance Criteria
## Aplikasi Mobile "Marketplace Mahasiswa"

### 1. Mahasiswa Pembeli (Primary User)
- **US-01 (Pencarian & Filter Barang):**
  - *Sebagai* mahasiswa pembeli, *saya ingin* mencari barang bekas berdasarkan kata kunci dan memfilternya berdasarkan kategori serta rentang harga, *agar* saya bisa menemukan kebutuhan kuliah/kos yang sesuai anggaran dengan cepat.
  - **Acceptance Criteria:** Menampilkan daftar produk yang relevan dalam waktu < 2 detik; filter kategori dan harga berfungsi akurat; menampilkan pesan kosong jika barang tidak ditemukan.
- **US-02 (Melihat Kredibilitas Penjual):**
  - *Sebagai* mahasiswa pembeli, *saya ingin* melihat lencana verifikasi NIM dan riwayat rating penjual pada halaman detail produk, *agar* saya yakin penjual adalah mahasiswa aktif yang tepercaya.
  - **Acceptance Criteria:** Lencana "Terverifikasi NIM" dan skor rata-rata rating tampil jelas di profil penjual.
- **US-03 (Chat Negosiasi Real-time):**
  - *Sebagai* mahasiswa pembeli, *saya ingin* mengirim pesan langsung kepada penjual di dalam aplikasi tanpa harus membagikan nomor WhatsApp terlebih dahulu, *agar* privasi kontak saya tetap terjaga saat menawar harga.
  - **Acceptance Criteria:** Pesan terkirim secara *real-time*; penjual menerima *push notification*; nomor telepon tetap tersembunyi sebelum kesepakatan.
- **US-04 (Menentukan Titik Temu COD & Memberi Ulasan):**
  - *Sebagai* mahasiswa pembeli, *saya ingin* memilih titik temu COD di area publik kampus dan memberikan ulasan setelah transaksi selesai, *agar* proses serah terima barang aman dan membantu reputasi penjual.
  - **Acceptance Criteria:** Tersedia daftar rekomendasi titik temu kampus berbasis GPS; form rating 1–5 bintang aktif setelah status transaksi "Selesai".

---

### 2. Mahasiswa Penjual (Primary User)
- **US-05 (Registrasi & Verifikasi NIM):**
  - *Sebagai* mahasiswa penjual, *saya ingin* mendaftar menggunakan email kampus/NIM dan menyetujui kebijakan privasi, *agar* akun saya terverifikasi dan dipercaya oleh calon pembeli.
  - **Acceptance Criteria:** Sistem memvalidasi format NIM/email kampus; pengguna wajib mencentang persetujuan privasi (UU PDP) sebelum akun aktif.
- **US-06 (Posting Produk dengan Foto):**
  - *Sebagai* mahasiswa penjual, *saya ingin* mengunggah foto barang langsung dari kamera atau galeri beserta judul, kategori, kondisi, dan harga, *agar* barang bekas saya cepat terjual.
  - **Acceptance Criteria:** Foto otomatis dikompresi sebelum diunggah ke Firebase Storage; listing langsung muncul di beranda setelah dipublikasikan.
- **US-07 (Mengelola Status Barang):**
  - *Sebagai* mahasiswa penjual, *saya ingin* mengubah status produk menjadi "Terjual" setelah transaksi selesai, *agar* tidak ada lagi calon pembeli yang menanyakan barang yang sudah laku.
  - **Acceptance Criteria:** Produk berstatus "Terjual" otomatis disembunyikan dari daftar pencarian aktif.

---

### 3. Admin / Moderator Kampus (Secondary User)
- **US-08 (Moderasi Konten & Laporan):**
  - *Sebagai* admin/moderator, *saya ingin* melihat daftar laporan listing yang melanggar kebijakan kampus (seperti kunci jawaban ujian atau barang ilegal) dan menghapusnya, *agar* ekosistem marketplace tetap aman dan sesuai tata tertib kampus.
  - **Acceptance Criteria:** Admin dapat melihat daftar laporan masuk dan menonaktifkan/menghapus listing terlarang beserta notifikasi peringatan ke penjual.