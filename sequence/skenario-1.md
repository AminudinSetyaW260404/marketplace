# Sequence Diagram – Skenario 1: Alur Utama (Happy Path) Transaksi COD
## Aplikasi Mobile "Marketplace Mahasiswa"

Diagram sekuens berikut menggambarkan urutan interaksi kronologis antara Mahasiswa Pembeli, Antarmuka Flutter, Layanan Firebase, dan Mahasiswa Penjual mulai dari pencarian produk hingga kesepakatan titik temu COD dan pemberian rating.

```mermaid
sequenceDiagram
    actor Pembeli as Mahasiswa Pembeli
    participant UI as Flutter App (UI & Provider)
    participant Firestore as Cloud Firestore
    participant FCM as Firebase Cloud Messaging
    actor Penjual as Mahasiswa Penjual

    Pembeli->>UI: 1. Cari produk & filter kategori/harga
    UI->>Firestore: 2. Query koleksi products (status == 'tersedia')
    Firestore-->>UI: 3. Kembalikan daftar produk & status verifikasi NIM
    UI-->>Pembeli: 4. Tampilkan katalog produk

    Pembeli->>UI: 5. Pilih produk & klik "Chat Penjual"
    Pembeli->>UI: 6. Kirim pesan negosiasi harga
    UI->>Firestore: 7. Simpan dokumen pesan baru ke chat_rooms
    Firestore->>FCM: 8. Trigger notifikasi pesan masuk
    FCM-->>Penjual: 9. Tampilkan Push Notification
    Penjual->>UI: 10. Balas pesan & sepakati harga COD

    Pembeli->>UI: 11. Pilih metode COD & titik temu kampus (GPS)
    UI->>Firestore: 12. Buat dokumen transaksi (status: 'berlangsung')
    Firestore-->>Penjual: 13. Notifikasi kesepakatan titik temu COD

    Note over Pembeli,Penjual: Pertemuan COD & serah terima barang di area kampus

    Pembeli->>UI: 14. Klik "Selesaikan Transaksi" & isi rating (1-5 bintang)
    UI->>Firestore: 15. Update status transaksi 'selesai', produk 'terjual', & simpan rating
    Firestore-->>UI: 16. Konfirmasi transaksi & pembaruan reputasi penjual
```