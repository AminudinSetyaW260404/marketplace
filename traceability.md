# Matriks Keterlacakan (Traceability Matrix)
## Aplikasi Mobile "Marketplace Mahasiswa"

Matriks ini memetakan keterkaitan antara Kebutuhan Fungsional (SRS), User Stories, Use Case, dan Komponen Implementasi pada arsitektur Flutter + Firebase.

| ID Kebutuhan (SRS) | User Story | Use Case | Model & Service Terkait | Layar Antarmuka (Screen) |
| :--- | :--- | :--- | :--- | :--- |
| **FR-01** (Registrasi & Verifikasi NIM) | US-05 | UC-01 | `UserModel`, `AuthService` (Firebase Auth) | `RegisterNimScreen`, `LoginScreen` |
| **FR-02** (Posting Produk + Foto) | US-06, US-07 | UC-02 | `ProductModel`, `StorageService`, `FirestoreService` | `AddProductScreen`, `ProfileScreen` |
| **FR-03** (Pencarian & Filter Katalog) | US-01, US-02 | UC-03 | `ProductModel`, `FirestoreService`, `ProductProvider` | `HomeScreen`, `ProductDetailScreen` |
| **FR-04** (Chat Jual-Beli Real-time) | US-03 | UC-03 | `ChatRoom`, `Message`, `NotificationService` (FCM) | `ChatListScreen`, `ChatRoomScreen` |
| **FR-05** (Transaksi COD/Transfer & Rating) | US-04 | UC-03 | `TransactionModel`, `Rating`, `geolocator` | `ChatRoomScreen`, `TransactionHistoryScreen` |
| **FR-06** (Moderasi & Pelaporan) | US-08 | UC-03 (A2) | `Report`, `FirestoreService` | `ProductDetailScreen` (Tombol Laporkan) |