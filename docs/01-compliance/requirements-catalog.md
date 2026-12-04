# Requirements & Compliance Catalog (R1–R6)
## Aplikasi Mobile "Marketplace Mahasiswa"

| Kode | Kategori | Deskripsi Aturan Kepatuhan & Keamanan | Implementasi Teknis |
| :--- | :--- | :--- | :--- |
| **R1** | Autentikasi & Identitas | Pengguna wajib menggunakan email kampus atau NIM yang valid untuk memastikan transaksi hanya dilakukan antar civitas akademika. | Validasi format NIM & email kampus pada pendaftaran akun. |
| **R2** | Persetujuan Privasi (UU PDP) | Sistem wajib meminta persetujuan eksplisit (*informed consent*) sebelum mengumpulkan data pribadi pengguna sesuai Pasal 20 UU No. 27 Tahun 2022. | Kotak centang persetujuan Kebijakan Privasi sebelum tombol Daftar aktif. |
| **R3** | Minimisasi Data (PRV-02) | Data sensitif seperti nomor telepon dan alamat kos tidak ditampilkan secara publik pada halaman katalog produk. | Pembatasan akses field pada model & aturan keamanan database. |
| **R4** | Keamanan Penyimpanan Lokal | Menonaktifkan pencadangan otomatis data aplikasi ke cloud publik (*auto-backup*) untuk mencegah kebocoran sesi atau data lokal perangkat. | Konfigurasi `android:allowBackup="false"` pada `AndroidManifest.xml`. |
| **R5** | Bebas Pelacak Pihak Ketiga | Aplikasi tidak menggunakan SDK analitik atau pelacak iklan pihak ketiga yang mengumpulkan profil perilaku mahasiswa tanpa izin. | Tidak menyertakan library iklan/tracker eksternal pada `pubspec.yaml`. |
| **R6** | Moderasi Konten (UGC) | Sistem menyediakan mekanisme pelaporan untuk mencegah peredaran barang terlarang (kunci jawaban ujian, obat terlarang, senjata). | Fitur pelaporan listing dan moderasi oleh admin kampus. |