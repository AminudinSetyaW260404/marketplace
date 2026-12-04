# Dokumentasi Use Case
## Aplikasi Mobile "Marketplace Mahasiswa"

### 1. Daftar Aktor
1. **Mahasiswa Penjual:** Mahasiswa terverifikasi yang memasang listing barang, merespons chat, dan menyelesaikan transaksi.
2. **Mahasiswa Pembeli:** Mahasiswa terverifikasi yang mencari barang, melakukan negosiasi, dan memberikan ulasan.
3. **Admin / Moderator:** Pengelola dari perwakilan mahasiswa/kampus yang memoderasi konten dan menindaklanjuti laporan.

---

### 2. Spesifikasi Use Case Utama

#### UC-01: Registrasi dan Verifikasi NIM
- **Aktor:** Mahasiswa (Penjual / Pembeli)
- **Precondition:** Pengguna memiliki email kampus aktif atau Kartu Tanda Mahasiswa (KTM).
- **Alur Utama (Main Flow):**
  1. Pengguna membuka halaman registrasi dan mengisi nama lengkap, NIM, email kampus, dan kata sandi.
  2. Pengguna membaca dan mencentang kotak persetujuan Kebijakan Privasi (kepatuhan UU PDP).
  3. Sistem mengirim tautan verifikasi ke email kampus atau memvalidasi unggahan foto KTM.
  4. Pengguna melakukan konfirmasi verifikasi.
  5. Sistem mengaktifkan akun dan memberikan lencana *Terverifikasi NIM*.
- **Alur Alternatif (Alternative Flow):**
  - *A1 (Format email/NIM tidak valid):* Sistem menolak pendaftaran dan menampilkan pesan peringatan agar menggunakan identitas kampus yang sah.

---

#### UC-02: Posting Produk Bekas
- **Aktor:** Mahasiswa Penjual
- **Precondition:** Penjual sudah login dan memiliki status terverifikasi NIM.
- **Alur Utama (Main Flow):**
  1. Penjual menekan tombol "+ Jual Barang".
  2. Penjual memilih sumber foto (Kamera atau Galeri) dan memilih maksimal 5 foto barang.
  3. Penjual mengisi judul, kategori, harga, deskripsi kondisi, dan area kampus.
  4. Penjual menekan tombol "Publikasikan".
  5. Sistem mengompresi foto, mengunggahnya ke Cloud Storage, dan menyimpan data produk ke Cloud Firestore.
- **Alur Alternatif (Alternative Flow):**
  - *A1 (Data wajib kosong atau foto gagal diunggah):* Sistem menampilkan pesan error dan mempertahankan isian formulir agar penjual dapat mencoba ulang.

---

#### UC-03: Pencarian, Chat Negosiasi, dan Kesepakatan COD
- **Aktor:** Mahasiswa Pembeli, Mahasiswa Penjual
- **Precondition:** Pembeli telah login dan memilih salah satu produk yang tersedia.
- **Alur Utama (Main Flow):**
  1. Pembeli mencari produk menggunakan kata kunci dan filter kategori/harga.
  2. Pembeli membuka halaman detail produk dan menekan tombol "Chat Penjual".
  3. Pembeli mengirim pesan negosiasi harga; sistem mengirimkan notifikasi push ke penjual.
  4. Kedua pihak menyepakati harga dan memilih metode transaksi **COD**.
  5. Pembeli memilih titik temu aman di area publik kampus menggunakan fitur lokasi GPS.
  6. Setelah serah terima barang selesai, pembeli menekan "Selesaikan Transaksi" dan memberikan rating serta ulasan.
- **Alur Alternatif (Alternative Flow):**
  - *A1 (Metode Transfer):* Jika memilih transfer langsung, sistem menampilkan informasi rekening/kontak penjual yang sebelumnya disembunyikan demi privasi.
  - *A2 (Produk Terlarang/Penipuan):* Pembeli menekan tombol "Laporkan Listing" untuk diteruskan ke Admin/Moderator.