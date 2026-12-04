# Software Requirements Specification (SRS)
## Aplikasi Mobile "Marketplace Mahasiswa"

**Identitas Kelompok:**
- Aminuddin Setwa Wibawa (2200016151)
- Candra Valentino (2200016023)
- Laksana Yoga Kurniawan (2200016055)
- Baruna C Satriani (2200016026)

**Program Studi:** Sistem Informasi – Universitas Ahmad Dahlan (2026)

---

### 1. Gambaran Umum Sistem
**Marketplace Mahasiswa** adalah aplikasi mobile (Android dan iOS) berbasis *cross-platform* Flutter dengan backend Firebase yang memfasilitasi jual-beli barang bekas layak pakai (buku kuliah, elektronik, perlengkapan kos, pakaian) khusus antar civitas kampus dengan target 5.000 pengguna aktif.

#### 1.1 Tujuan
Menyediakan kanal transaksi terpusat yang terstruktur, dilengkapi mekanisme kepercayaan berbasis verifikasi Nomor Induk Mahasiswa (NIM), komunikasi *real-time* di dalam aplikasi, serta sistem rating dan titik temu Cash on Delivery (COD) yang aman di area kampus.

#### 1.2 Batasan Ruang Lingkup
- **Dalam Ruang Lingkup (In-Scope):** Registrasi & verifikasi NIM, posting produk + foto, pencarian & filter katalog, chat *real-time*, pencatatan transaksi (Transfer/COD berbasis GPS), dan rating/ulasan.
- **Di Luar Ruang Lingkup (Out-of-Scope):** Integrasi kurir logistik pihak ketiga, *payment gateway* otomatis / rekening bersama (*escrow*), dan sistem lelang (*bidding*).

---

### 2. Kebutuhan Fungsional (Functional Requirements)

| ID | Fitur Utama | Deskripsi Kebutuhan Fungsional |
| :--- | :--- | :--- |
| **FR-01** | Registrasi & Verifikasi NIM | Sistem harus memvalidasi identitas pengguna menggunakan email kampus (`@webmail.uad.ac.id`) atau unggahan foto KTM untuk memberikan status/lencana akun terverifikasi. |
| **FR-02** | Posting Produk + Foto | Pengguna terverifikasi dapat membuat iklan barang bekas berisi judul, kategori, harga, deskripsi kondisi, lokasi area kampus, dan maksimal 5 foto dari kamera/galeri. |
| **FR-03** | Pencarian & Filter Katalog | Pengguna dapat mencari barang berdasarkan kata kunci serta menyaring hasil berdasarkan kategori, rentang harga (min-max), dan lokasi kampus. |
| **FR-04** | Chat Jual-Beli Real-time | Pembeli dan penjual dapat berkomunikasi secara *real-time* di dalam ruang obrolan aplikasi dengan notifikasi pesan masuk (*push notification*). |
| **FR-05** | Transaksi & Sistem Rating | Pengguna dapat menyepakati metode transaksi (Transfer langsung atau COD dengan pemilihan titik temu publik di peta kampus), menandai barang terjual, serta memberikan rating (1–5 bintang) dan ulasan. |
| **FR-06** | Moderasi & Pelaporan | Pengguna dapat melaporkan listing atau akun yang melanggar aturan; Admin/Moderator dapat meninjau laporan dan menghapus konten barang terlarang. |

---

### 3. Kebutuhan Non-Fungsional (Non-Functional Requirements)

| ID | Aspek | Spesifikasi Kebutuhan |
| :--- | :--- | :--- |
| **NFR-01** | Platform & Kompabilitas | Berjalan pada Android (minimal Android 8.0 / API 26) dan iOS (minimal iOS 13.0) dari satu *codebase* Flutter (Dart). |
| **NFR-02** | Kinerja Real-time | Pengiriman pesan chat dan notifikasi push berlangsung secara *real-time* dengan latensi di bawah 2 detik dalam kondisi jaringan normal. |
| **NFR-03** | Keamanan & Privasi (UU PDP) | Mematuhi UU No. 27 Tahun 2022 tentang Pelindungan Data Pribadi: persetujuan privasi saat registrasi, minimisasi data (nomor HP dan alamat kos tidak ditampilkan publik), enkripsi TLS/HTTPS, dan *Firestore Security Rules* per pengguna. |
| **NFR-04** | Kapasitas & Skalabilitas | Mampu menampung hingga 5.000 mahasiswa terdaftar dengan optimasi paginasi (*lazy loading*) dan kompresi gambar sebelum unggah ke Cloud Storage. |
| **NFR-05** | Ketergunaan (*Usability*) | Alur registrasi maksimal 3 langkah dan antarmuka mengikuti pola standar *e-commerce* sehingga mudah dipahami tanpa pelatihan khusus. |