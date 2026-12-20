
# Studi Kasus 2 — Build Tidak Reproducible

## 1. Skenario

Build aplikasi berhasil di laptop developer, tetapi mengalami error `module not found` ketika dijalankan melalui CI.

## 2. Diagnosis

### Pemeriksaan 1 — Lockfile
Perintah:
`git ls-files package-lock.json`

Hasil: `package-lock.json` sudah dilacak oleh Git.

### Pemeriksaan 2 — Perintah instalasi
Pemeriksaan workflow menunjukkan CI menggunakan `npm ci`.

Hasil: Sesuai standar reproducible install.

### Pemeriksaan 3 — Versi Node.js
Project menggunakan `.nvmrc` dengan versi Node.js `20.11.1`.

GitHub Actions menggunakan `node-version-file: .nvmrc`.

Namun, Node.js lokal menggunakan versi `24.15.0`, sehingga terdapat perbedaan versi antara laptop dan CI.

NVM belum tersedia di PowerShell untuk mengganti versi Node secara langsung.

### Pemeriksaan 4 — Cache CI
Workflow menggunakan `cache: npm` pada actions/setup-node.

Hasil: Cache npm sudah diaktifkan dan menggunakan lockfile sebagai dasar cache key secara default.

### Pemeriksaan 5 — Environment
Pemeriksaan terhadap `index.js`, `package.json`, `Dockerfile`, dan `ci.yml` tidak menemukan penggunaan environment variable secara eksplisit.

## 3. Perbaikan Standar

1. Memastikan `package-lock.json` masuk repository Git.
2. Menggunakan `npm ci` pada CI.
3. Menambahkan `.nvmrc` dengan versi Node.js 20.11.1.
4. Menggunakan `node-version-file: .nvmrc` pada GitHub Actions.
5. Mengaktifkan cache npm berdasarkan lockfile.
6. Menyamakan versi Node.js lokal dan CI menggunakan version manager atau instalasi Node yang sesuai.

## 4. Hasil

Hasil pemeriksaan konfigurasi menunjukkan bahwa:
- Lockfile sudah di-commit.
- CI menggunakan `npm ci`.
- Versi Node.js CI mengikuti `.nvmrc`.
- Cache npm sudah aktif.
- Tidak ditemukan penggunaan environment variable secara eksplisit pada file yang diperiksa.

GitHub Actions juga berhasil menjalankan empat job:
- Build
- Test Application
- Security Audit
- Docker Build

Semua job berhasil pada pengujian pipeline dengan kode yang benar.

## 5. Analisis

Reproducibility dipengaruhi oleh konsistensi lockfile, perintah instalasi, versi Node.js, cache, dan environment.

Perbedaan versi Node.js lokal dan CI berpotensi menyebabkan perbedaan perilaku aplikasi. Oleh karena itu, versi Node.js perlu disamakan untuk mengurangi risiko kegagalan build.

## 6. Kesimpulan

Pemeriksaan menunjukkan konfigurasi utama CI sudah menggunakan prinsip reproducible build. Perbedaan versi Node.js lokal dan CI menjadi temuan yang perlu diperhatikan dan diselaraskan.
