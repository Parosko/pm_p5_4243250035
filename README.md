# Tugas Rutin 5 — Halaman Menu UMKM Kuliner Medan

Aplikasi satu halaman untuk **Warung Bakso Mas Budi** (Jl. STM No. 18, Medan) menggunakan Flutter dan Material Design 3 (`material_ui`).

## Identitas

- **Nama:** `Farizky Aulia Lubis`
- **NIM:** `4243250035`
- **Kelas:** `PSIK 24C`
- **Mata Kuliah:** Pemrograman Mobile 

---

## Tangkapan Layar

| Mode Terang (*Light Mode*) | Mode Gelap (*Dark Mode*) |
| :---: | :---: |
| ![Mode Terang](screenshots/lightMode.png) | ![Mode Gelap](screenshots/darkMode.png) |

---

## Diagram Widget Tree

```mermaid
flowchart TD
    A["KulinerMedanApp [Stateless]"] --> B["MaterialApp (theme & darkTheme)"]
    B --> C["HalamanMenuUmkm [Stateless]"]
    C --> D["Scaffold"]
    D --> E["AppBar + IconButton"]
    D --> F["FloatingActionButton"]
    D --> G["SingleChildScrollView -> Column"]
    G --> H["Identitas UMKM (Container, Text)"]
    G --> I["Shortcut (FilledButton, OutlinedButton)"]
    G --> J["Informasi Kontak (Card -> 3x ListTile)"]
    G --> K["Daftar Menu (5x KartuMenu [Stateless])"]
    K --> L["Text (nama & harga) + Chip (kategori)"]
    K --> M["TombolFavorit [Stateful] -> IconButton + SnackBar"]
```

---

## Penjelasan Arsitektur Flutter & Pemilihan State

Pada arsitektur Flutter, tampilan dibangun melalui tiga struktur pohon yang saling terhubung. **Widget tree** merupakan konfigurasi *immutable* yang mendeskripsikan apa yang ingin ditampilkan dan dibuat ulang setiap kali `build()` dipanggil. **Element tree** berperan sebagai jembatan yang bertahan lama antara konfigurasi dan layar; ia menyimpan objek `State`, mencocokkan widget baru dengan widget lama berdasarkan tipe dan *key*, serta berfungsi sebagai `BuildContext`. Sementara itu, **RenderObject tree** bertugas menghitung ukuran dan posisi (*layout*) lalu menggambarnya ke layar (*paint*).

Ketika `setState()` dipanggil, Flutter menandai *element* terkait sebagai kotor, memanggil ulang `build()`, dan hanya memperbarui properti yang berubah sehingga aplikasi tetap ringan. Berdasarkan mekanisme ini, `KulinerMedanApp`, `HalamanMenuUmkm`, dan `KartuMenu` dirancang sebagai **`StatelessWidget`** karena tampilannya hanya bergantung pada konfigurasi tema dan parameter data (`nama`, `harga`, `kategori`) tanpa state internal yang berubah. Sebaliknya, `TombolFavorit` dibuat sebagai **`StatefulWidget`** kecil karena menyimpan status `_favorit` yang berubah saat ditekan pengguna. Pemisahan ini memastikan pemanggilan `setState()` hanya membangun ulang `TombolFavorit` beserta ikon dan `SnackBar`-nya, tanpa membangun ulang seluruh halaman profil UMKM maupun daftar menu lainnya.

---

## Pengujian & Analisis Kode

```powershell
flutter analyze
flutter test
```

---

## Pernyataan Penggunaan AI

Dalam pengerjaan tugas ini, saya menggunakan bantuan AI untuk menyusun struktur awal proyek, membantu penyusunan README serta memvalidasi implementasi widget Material.Seluruh kode, konsep UMKM, tangkapan layar, dan hasil pengujian telah saya periksa dan jalankan secara langsung.
