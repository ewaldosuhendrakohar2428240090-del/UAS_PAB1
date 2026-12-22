# Dokumentasi Penggunaan AI — Projek `UASA_Projek` (Coffee Shop Palembang)

Berikut adalah rekap kronologis setiap *prompt* dan hasil pengerjaan aplikasi **Coffee Shop Palembang** (`d:\Ewaldo\PAB1 SI5B\UASA_Projek`) menggunakan bantuan AI:

---

## 1. Pembuatan Awal Projek (`UASA_Projek`)
- **Prompt**: Membuat aplikasi katalog **Coffee Shop Palembang** berdasarkan spesifikasi `UAS_Projek` (`SI0026-131089-002-6-tX6.pptx`) dan referensi `wisata_candi`, minimal 7 variabel (foto, nama coffee shop, lokasi, jam buka, dll.) dan diletakkan di folder `UASA_Projek`.
- **Hasil**:
  - Membuat projek Flutter `coffee_shop_palembang` di `d:\Ewaldo\PAB1 SI5B\UASA_Projek`.
  - Membuat model `CoffeeShop` (`lib/models/coffee_shop.dart`) dengan 14 variabel (`id`, `nama`, `gambar`, `rating`, `alamat`, `namaJalan`, `kodePos`, `kecamatan`, `jamBuka`, `kisaranHarga`, `menuAndalan`, `fasilitas`, `deskripsi`, `isFavorite`, `isSaved`).
  - Mengisi 15 data nyata coffee shop di Palembang (`lib/data/coffee_shop_data.dart`).
  - Membangun 5 layar utama sesuai spesifikasi: `HomeScreen`, `DetailScreen`, `SearchScreen`, `FavoriteScreen`, dan `ProfileScreen` dengan `BottomNavigationBar` di `MainScreen`.

## 2. Perombakan UI, Perbaikan Tombol, & Penambahan Halaman Login
- **Prompt**: Merombak UI `UASA_Projek` agar lebih rapi, memperbaiki tombol yang belum berfungsi (Like, Save, dll.), dan menambahkan halaman Login.
- **Hasil**:
  - Menambahkan `LoginScreen` (`lib/screens/login_screen.dart`) sebagai halaman awal dengan validasi Nama, Email, dan Password.
  - Memperbaiki tombol **Like (Favorit)**, **Save (Bookmark)**, dan **Salin Alamat** pada `CoffeeShopCard` dan `DetailScreen` agar tersinkronisasi di semua halaman.
  - Memperbarui `FavoriteScreen` menjadi **Koleksi Saya** dengan 2 tab (**Favorit** dan **Disimpan**).
  - Memperbarui `ProfileScreen` dengan statistik Favorit/Disimpan, dialog **Edit Profil**, dan tombol **Keluar (Logout)**.

## 3. Penggunaan Image URL & Layout Responsif (Web 4 Kolom, Android 2 Kolom)
- **Prompt**: Mengambil foto setiap cafe menggunakan Image URL dari internet, menyamakan dengan lokasi, mengubah UI Home menjadi **4 cafe per baris di Web** dan **2 cafe per baris di Android**, serta membatasi platform hanya **Android dan Web**.
- **Hasil**:
  - Memperbarui `lib/data/coffee_shop_data.dart` dan seluruh tampilan gambar menggunakan `Image.network` dengan URL foto dari internet (`images.unsplash.com`).
  - Mengatur `HomeScreen` agar responsif menggunakan `LayoutBuilder` + `kIsWeb` (**4 kolom** di Web, **2 kolom** di Android).
  - Menghapus folder platform `windows`, `linux`, `macos`, dan `ios` sehingga projek hanya mendukung **Android** dan **Web**.

## 4. Verifikasi Akhir
- `flutter analyze`: `No issues found!`
- `flutter test` (`test/widget_test.dart`): `All tests passed!`
