
# Studi Kasus 1 — Dependency Hell

## 1. Skenario
Terdapat dua service yang membutuhkan versi dependensi berbeda:
- Service A membutuhkan libX versi 1.x.
- Service B membutuhkan libX versi 2.x.

Kedua service harus berjalan pada satu server tanpa konflik dependensi.

## 2. Identifikasi Konflik

Hasil pemeriksaan dependensi:

| Service | Dependensi | Versi |
|---|---|---|
| Service A | libX | 1.0.0 |
| Service B | libX | 2.0.0 |

Konflik dapat terjadi apabila kedua service dipaksa menggunakan satu lingkungan dependensi yang sama.

## 3. Strategi Penyelesaian

Strategi yang dipilih adalah isolasi container menggunakan Docker.

Masing-masing service memiliki Dockerfile, package.json, dan lingkungan dependensi sendiri.

Gambaran arsitektur:

Server
├── Container Service A
│   └── libX 1.0.0
└── Container Service B
    └── libX 2.0.0

## 4. Bukti Implementasi

Dockerfile dibuat secara terpisah:
- service-a/Dockerfile
- service-b/Dockerfile

Hasil pemeriksaan dependensi:
- Service A: libx@1.0.0
- Service B: libx@2.0.0

Hasil pengujian Docker:
- docker run --rm service-a:1.0.0
  Output: Versi libX: 1.0.0
- docker run --rm service-b:2.0.0
  Output: Versi libX: 2.0.0

Kedua Docker image berhasil dibangun dan dijalankan.

## 5. Alasan Pemilihan Strategi

Isolasi container dipilih karena setiap service memiliki lingkungan dan dependensi masing-masing. Perbedaan versi library tidak saling mengganggu meskipun kedua service dijalankan pada server yang sama.

Strategi ini juga memudahkan pengelolaan, deployment, dan pemeliharaan setiap service secara terpisah.

## 6. Kesimpulan

Konflik dependensi dapat diatasi menggunakan isolasi container. Service A berhasil menggunakan libX versi 1.0.0, sedangkan Service B menggunakan libX versi 2.0.0 tanpa konflik.
