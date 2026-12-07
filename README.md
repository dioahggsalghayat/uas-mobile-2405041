# Katalog UMKM

Aplikasi katalog produk UMKM untuk UAS Pemrograman Mobile. Proyek menggunakan Flutter, model produk, repository lokal, dan halaman UI yang dipisahkan berdasarkan fitur.

## Menjalankan aplikasi

```bash
flutter pub get
flutter run
```

Untuk menjalankan di Chrome:

```bash
flutter run -d chrome
```

Login dan pendaftaran adalah simulasi lokal tanpa backend. Masukkan email berformat valid dan password minimal 4 karakter. Data produk disimpan dalam memori, sehingga perubahan kembali ke data awal setelah aplikasi dimulai ulang. Profil mahasiswa menampilkan Dio Ahggsal Ghayat, NIM 2405041, dan dio@gmail.com.

## Fitur

- Login dan pendaftaran lokal.
- Katalog produk dengan pencarian real-time dan `ListView.builder`.
- Detail produk dengan edit serta hapus menggunakan dialog konfirmasi.
- Form tambah/edit produk dengan URL gambar opsional.
- Profil dengan menu Edit Profil, Pengaturan, Tentang Aplikasi, dan Keluar.
- CRUD produk melalui repository berbasis `ChangeNotifier`.

## Struktur kode

```text
lib/
├── data/product_repository.dart
├── models/product.dart
├── screens/
│   ├── home_screen.dart
│   ├── login_screen.dart
│   ├── product_detail_screen.dart
│   ├── product_form_screen.dart
│   └── profile_screen.dart
├── widgets/product_image.dart
└── main.dart
```
