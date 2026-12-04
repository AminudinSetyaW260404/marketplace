# Sequence Diagram – Skenario 2: Perlindungan Privasi & Data Pribadi (UU PDP)
## Aplikasi Mobile "Marketplace Mahasiswa"

Diagram sekuens berikut menggambarkan mekanisme kepatuhan terhadap UU No. 27 Tahun 2022 tentang Pelindungan Data Pribadi (UU PDP), meliputi persetujuan eksplisit saat registrasi, validasi identitas NIM, serta pembatasan akses data sensitif (nomor telepon dan alamat kos) menggunakan Firestore Security Rules.

```mermaid
sequenceDiagram
    actor Pengguna as Mahasiswa Baru
    participant UI as Flutter App (Register Screen)
    participant Auth as Firebase Authentication
    participant Rules as Firestore Security Rules
    participant DB as Cloud Firestore

    Pengguna->>UI: 1. Isi formulir pendaftaran (Nama, NIM, Email Kampus, No. HP, Alamat)
    UI-->>Pengguna: 2. Tampilkan ringkasan Kebijakan Privasi (UU PDP)
    
    alt Pengguna tidak mencentang persetujuan privasi
        Pengguna->>UI: 3a. Klik Daftar tanpa centang persetujuan
        UI-->>Pengguna: 4a. Tolak proses & tampilkan peringatan persetujuan wajib
    else Pengguna menyetujui kebijakan privasi
        Pengguna->>UI: 3b. Centang "Setuju Kebijakan Privasi" & klik Daftar
        UI->>Auth: 4b. Buat akun (createUserWithEmailAndPassword)
        Auth-->>UI: 5b. Kembalikan UID & kirim email verifikasi kampus
        UI->>Rules: 6b. Request simpan profil ke koleksi users/{uid}
        Rules->>Rules: 7b. Validasi request.auth.uid == uid
        Rules->>DB: 8b. Simpan data profil (isVerified: false, privateData terproteksi)
        DB-->>UI: 9b. Konfirmasi registrasi berhasil
    end

    Note over Pengguna,DB: Mekanisme Minimisasi Data Saat Browsing Publik
    actor PembeliLain as Mahasiswa Pembeli Lain
    PembeliLain->>UI: 10. Buka halaman detail produk milik Pengguna
    UI->>Rules: 11. Request baca profil penjual
    Rules->>DB: 12. Ambil hanya field publik (Nama, NIM terverifikasi, Rating)
    Note right of Rules: Field sensitif (noTelepon & alamatKos) diblokir dari tampilan publik
    DB-->>UI: 13. Kembalikan data publik terbatas
    UI-->>PembeliLain: 14. Tampilkan profil penjual tanpa mengekspos kontak/alamat pribadi
```