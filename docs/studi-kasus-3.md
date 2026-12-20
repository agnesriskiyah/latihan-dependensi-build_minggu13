
# Studi Kasus 3 — Dependensi Usang & Rentan

## 1. Skenario

Tim menemukan vulnerability pada dependensi project melalui npm audit.
Tim harus memperbaiki kerentanan tanpa sembarangan menggunakan npm audit fix --force.

## 2. Klasifikasi Vulnerability

Hasil audit awal project utama:

| Severity | Jumlah |
|---|---:|
| Critical | 0 |
| High | 3 |
| Moderate | 1 |
| Low | 3 |
| Total | 7 |

Dependensi yang terdampak:
- body-parser
- cookie
- path-to-regexp
- qs
- send
- serve-static

Express merupakan direct dependency, sedangkan paket lainnya merupakan transitive dependency.

## 3. Prioritas Penanganan

Kerentanan high dan moderate diprioritaskan untuk diperiksa.
Pemeriksaan npm ls menunjukkan bahwa paket-paket terdampak merupakan bagian dari dependency tree Express.

## 4. Proses Perbaikan

1. Membuat branch terpisah:
   case-study/dependencies-security

2. Menjalankan npm audit.

3. Menjalankan npm audit fix.
   Hasil: jumlah vulnerability masih 7 karena perbaikan memerlukan versi Express di luar rentang yang ditetapkan.

4. Memperbarui Express secara langsung:
   npm install express@4.22.3 --save-exact

5. Hasil pembaruan:
   14 packages changed dan ditemukan 0 vulnerabilities.

6. Menguji kembali aplikasi menggunakan npm start dan Invoke-RestMethod http://localhost:3000.

7. Melakukan audit pada project utama, Service A, dan Service B.

## 5. Hasil Pengujian

| Project | Hasil npm audit |
|---|---|
| Project utama | 0 vulnerabilities |
| Service A | 0 vulnerabilities |
| Service B | 0 vulnerabilities |

Hasil npm ls menunjukkan:
- express@4.22.3
- body-parser@1.20.9
- cookie@0.7.2
- path-to-regexp@0.1.13
- qs@6.16.3
- send@0.19.2
- serve-static@1.16.3

Aplikasi berhasil dijalankan dan endpoint localhost:3000 memberikan respons yang sesuai.

## 6. Strategi Pencegahan

Dependabot atau Renovate dapat diaktifkan untuk memantau pembaruan dependensi dan memberikan notifikasi ketika terdapat versi baru atau kerentanan keamanan.

Setiap pembaruan perlu diperiksa dan diuji sebelum digabungkan ke branch utama.

## 7. Kesimpulan

Kerentanan dependensi dapat ditangani melalui proses audit, klasifikasi, prioritas, pembaruan versi, dan pengujian.

Pada project ini, 7 vulnerability berhasil dihilangkan setelah Express diperbarui ke versi 4.22.3. Seluruh project menunjukkan 0 vulnerabilities pada audit akhir.

Penggunaan npm audit fix --force perlu dihindari secara sembarangan karena dapat memaksa perubahan versi di luar rentang yang ditentukan dan berpotensi menimbulkan masalah kompatibilitas.
