# Class Diagram
## Aplikasi Mobile "Marketplace Mahasiswa"

Diagram kelas berikut menggambarkan struktur entitas data utama, atribut, metode, serta relasi antarobjek yang diimplementasikan pada lapisan model aplikasi Flutter dan skema basis data Cloud Firestore.

```mermaid
classDiagram
    class User {
        +String uid
        +String nama
        +String nim
        +String emailKampus
        +String noTelepon
        +String alamatKos
        +bool isVerified
        +double ratingRataRata
        +register()
        +verifikasiNIM()
        +updateProfil()
    }

    class Product {
        +String productId
        +String sellerId
        +String judul
        +String kategori
        +double harga
        +String kondisi
        +String lokasiKampus
        +List~String~ fotoUrls
        +String status
        +DateTime createdAt
        +createListing()
        +updateStatus()
        +deleteListing()
    }

    class ChatRoom {
        +String roomId
        +String productId
        +String buyerId
        +String sellerId
        +String lastMessage
        +DateTime updatedAt
        +getMessages()
        +sendMessage()
    }

    class Message {
        +String messageId
        +String senderId
        +String text
        +DateTime timestamp
        +bool isRead
        +markAsRead()
    }

    class Transaction {
        +String transactionId
        +String productId
        +String buyerId
        +String sellerId
        +String metodePembayaran
        +String titikTemuCOD
        +double latitude
        +double longitude
        +String statusTransaksi
        +buatTransaksi()
        +konfirmasiSelesai()
    }

    class Rating {
        +String ratingId
        +String transactionId
        +String reviewerId
        +String targetUserId
        +int skorBintang
        +String ulasan
        +submitRating()
    }

    class Report {
        +String reportId
        +String reporterId
        +String targetId
        +String alasan
        +String statusLaporan
        +kirimLaporan()
        +tindakLanjutiAdmin()
    }

    User "1" --> "0..*" Product : menjual
    User "1" --> "0..*" ChatRoom : berpartisipasi
    Product "1" --> "0..*" ChatRoom : dibahas dalam
    ChatRoom "1" *-- "1..*" Message : berisi
    Product "1" --> "0..1" Transaction : ditransaksikan
    User "1" --> "0..*" Transaction : melakukan
    Transaction "1" --> "0..1" Rating : menghasilkan
    User "1" --> "0..*" Report : melaporkan
```