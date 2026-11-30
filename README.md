# MyPortfolio Mobile

[![CI](https://github.com/rezkyrise/myportofolio_mobile/actions/workflows/main.yaml/badge.svg?branch=main)](https://github.com/rezkyrise/myportofolio_mobile/actions/workflows/main.yaml)

Aplikasi portofolio pribadi multiplatform yang dibuat dengan Flutter dan Dart. Halaman utama menampilkan identitas pemilik, menu Skills dan Experience, aksi tambah, serta Logout dengan konfirmasi. Halaman berada di `lib/screens/`, sedangkan drawer dan kartu aksi berada di `lib/widgets/`; `lib/main.dart` menjadi entry point aplikasi.

## Fitur

- Kartu profil berisi NPM, nama, dan kelas.
- Login menggunakan token dari backend Django. Jika token ditolak saat menyimpan, aplikasi meminta login ulang dan mempertahankan isian formulir.
- Daftar Skill dan Experience dapat dibuka tanpa login dari kartu Home atau drawer. Ketuk item di daftar untuk membuka detailnya.
- Daftar dimuat dari backend Django, dapat disegarkan dengan menarik layar ke bawah, dan menyediakan tombol **Coba lagi** jika pemuatan gagal.
- Ikon Devicon ditampilkan di daftar dan detail Skill berdasarkan slug. Daftar memakai ikon bawaan jika slug kosong atau ikon gagal dimuat.
- Form Tambah Skill dengan validasi nama, kategori, tingkat kemahiran, dan dialog ringkasan.
- Form Tambah Experience dengan validasi kolom, kategori, tanggal, URL thumbnail, serta dialog ringkasan.
- Form Experience menampilkan pratinjau thumbnail. Foto pada halaman detail dapat dibuka dalam tampilan yang bisa diperbesar.
- Penambahan Skill dan Experience memerlukan login dan izin dari backend. Entri yang berhasil disimpan muncul saat daftar dibuka kembali.
- Drawer tersedia di setiap halaman untuk navigasi. Kartu Logout di Home meminta konfirmasi sebelum mengakhiri sesi.
- Tata letak formulir yang dapat digulir pada layar sempit atau saat keyboard terbuka.

## Struktur Proyek

```text
myportofolio_mobile/
├── .github/
│   └── workflows/
│       └── main.yaml             # workflow CI dan build APK
├── android/                  # berkas platform Android
├── ios/                      # berkas platform iOS
├── linux/                    # berkas platform Linux
├── macos/                    # berkas platform macOS
├── web/                      # berkas platform Web
├── windows/                  # berkas platform Windows
├── lib/
│   ├── main.dart                    # entry point, MyApp, dan tema aplikasi
│   ├── config.dart                 # konfigurasi aplikasi, termasuk URL API
│   ├── models/
│   │   ├── experience.dart         # model Experience
│   │   └── skill.dart              # model Skill
│   ├── screens/
│   │   ├── experience_form.dart    # formulir Experience
│   │   ├── experience_list_screen.dart # daftar publik dan detail Experience
│   │   ├── login_screen.dart       # halaman login
│   │   ├── menu.dart               # halaman utama dan kartu aksi
│   │   ├── skill_form.dart         # formulir Skill
│   │   └── skill_list_screen.dart  # daftar publik dan detail Skill
│   ├── services/
│   │   ├── api_client.dart        # komunikasi dengan backend API
│   │   └── auth_state.dart        # status autentikasi dan token
│   ├── theme/
│   │   └── portfolio_colors.dart   # palet warna dan latar bersama
│   └── widgets/
│       ├── action_card.dart       # kartu aksi
│       ├── auth_guard.dart        # pengarah tampilan berdasarkan login
│       └── left_drawer.dart       # drawer navigasi
├── test/
│   ├── api_client_test.dart         # tes kontrak HTTP Experience dengan MockClient
│   └── widget_test.dart            # tes navigasi, formulir, dan autentikasi
├── .gitignore                      # berkas/folder yang diabaikan Git
├── .metadata                       # metadata proyek Flutter
├── analysis_options.yaml           # aturan analisis Dart
├── pubspec.yaml                    # metadata, dependensi, dan aset
├── pubspec.lock                    # versi dependensi yang terkunci
└── README.md                       # dokumentasi proyek
```

Folder `build/` dan `.dart_tool/` serta file model `*.g.dart` dihasilkan otomatis.

## Menjalankan Proyek

Pasang Flutter SDK dan jalankan `flutter doctor` untuk memeriksa kesiapan platform yang akan digunakan. Dari root repo Flutter, pasang dependensi dan hasilkan kode serialisasi JSON:

```bash
flutter pub get
dart run build_runner build
```

### Chrome dengan Django lokal

Ikuti petunjuk setup di [repositori backend Django](https://github.com/rezkyrise/myportofolio). Jalankan server dari root repo Django:

```bash
python manage.py migrate
python manage.py runserver
```

Dari root repo Flutter, jalankan:

```bash
flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000
```

### Android dengan backend PWS

Jalankan `flutter devices` untuk melihat ID emulator atau perangkat Android, lalu ganti `<device-id>` pada perintah berikut:

```bash
flutter run -d <device-id> --dart-define=API_BASE_URL=https://m-rezky-myportofolio.pws.cs.ui.ac.id
```

Daftar dan detail bisa dibuka tanpa login. Untuk menambah entri, masuk dengan akun yang memiliki izin membuat data di backend. Endpoint publik tersedia di [API Skill](https://m-rezky-myportofolio.pws.cs.ui.ac.id/api/v1/skills/) dan [API Experience](https://m-rezky-myportofolio.pws.cs.ui.ac.id/api/v1/experiences/).

### Pemeriksaan dan APK

Jalankan pemeriksaan berikut dari root repo Flutter:

```bash
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
```

Workflow [GitHub Actions](https://github.com/rezkyrise/myportofolio_mobile/actions/workflows/main.yaml) membangun APK release dengan URL backend PWS. Unduh artefak `app-release-apk` dari run yang berhasil.

## Progres Mingguan

- **Tutorial 08:** setup Flutter, `InfoCard` dan `ItemCard`.
- **Tugas 7:** profil pribadi, 5 kartu aksi berwarna, SnackBar, bottom sheet detail, konfirmasi Logout.
- **Tutorial 09:** drawer, navigasi dan form tambah skill; halaman dan widget dirapikan ke folder terpisah.
- **Tugas 8:** membuat formulir Experience dengan validasi judul, organisasi, deskripsi, kategori, tanggal, dan URL thumbnail; menampilkan ringkasan isian setelah valid; menambahkan pratinjau thumbnail; menghubungkan formulir ke kartu Home dan drawer; serta menguji alur formulir dan layout layar sempit.
- **Tutorial 10:** menghubungkan aplikasi Flutter ke API Django untuk Skill dan Experience, menambahkan login token, mengirim formulir terautentikasi, memuat dan memperbarui daftar dari backend, serta menyiapkan build APK melalui GitHub Actions.
- **Tugas 9:** membuat halaman daftar dan detail publik untuk Skill dan Experience, menambahkan refresh dan tombol coba lagi, menyatukan navigasi drawer di semua halaman, serta menangani login ulang saat token ditolak. Menambahkan tes kontrak HTTP dengan `MockClient` dan tes widget untuk alur `401`, serta mengatur workflow APK release agar memakai backend Django di PWS.

## Pertanyaan Reflektif

### Tugas 7

1. **Widget tree** adalah susunan widget yang membentuk antarmuka Flutter. Sebuah widget dapat memiliki nol atau lebih widget anak dan menjadi bagian dari pohon yang berakar pada widget aplikasi. Pada proyek ini, `MyApp` membangun `MaterialApp`, yang menampilkan `MyHomePage`. Halaman tersebut membangun `Scaffold` dengan `AppBar` dan body. Body berisi `Container`, `SingleChildScrollView`, dan `Column`; di dalamnya terdapat kartu profil dan grid `ItemCard`. Hubungan induk-anak menentukan tata letak, batasan ukuran, dan bagaimana properti seperti tema atau konteks diwariskan.

2. **Widget yang digunakan dan fungsinya:**
   - `MaterialApp` mengatur kerangka aplikasi Material, tema, dan halaman awal.
   - `Scaffold` menyediakan struktur halaman seperti AppBar, body, serta tempat bagi SnackBar.
   - `AppBar` menampilkan judul halaman.
   - `Container` menggambar latar gradien.
   - `SingleChildScrollView` memungkinkan halaman digulir pada layar kecil.
   - `Column` dan `Row` menyusun konten secara vertikal dan horizontal.
   - `Card` dan `Padding` membentuk kartu profil beserta ruang di dalamnya.
   - `CircleAvatar` dan `Icon` menampilkan avatar dan ikon.
   - `Expanded` membagi ruang pada baris profil; `SizedBox` mengatur jarak dan lebar.
   - `Center` memusatkan isi kartu aksi.
   - `GridView.count` menyusun menu aksi dalam dua kolom.
   - `Text` menampilkan label dan isi informasi.
   - `Material` dan `InkWell` membentuk kartu aksi dengan efek ripple saat disentuh.
   - `ScaffoldMessenger` menampilkan dan mengelola SnackBar.
   - `SnackBar` memberi umpan balik saat tombol ditekan; `SnackBarAction` menawarkan aksi untuk membuka detail.
   - `AlertDialog` dan `TextButton` membentuk tampilan konfirmasi Logout.
   - `SafeArea` menjaga isi bottom sheet dari area sistem; `ListTile` menyusun setiap detail.
   - `MyApp`, `MyHomePage`, `InfoCard`, dan `ItemCard` adalah widget buatan proyek untuk mengatur aplikasi, halaman, informasi profil, dan kartu aksi.

3. **Fungsi `MaterialApp`:** widget ini menyiapkan fitur dasar aplikasi bergaya Material, termasuk tema dan navigasi. Ia umumnya menjadi root widget karena menjadi induk bagi halaman lain dan menyediakan konfigurasi yang dibutuhkan widget turunannya. Pada proyek ini, `MyApp` mengembalikan `MaterialApp` dengan `MyHomePage` sebagai halaman awal.

4. **Perbedaan `StatelessWidget` dan `StatefulWidget`:** `StatelessWidget` cocok untuk tampilan yang bergantung pada konfigurasi dan data yang tidak berubah selama umur widget. `StatefulWidget` digunakan ketika tampilan perlu berubah sebagai respons terhadap state lokal, misalnya nilai penghitung atau status pilihan. `MyHomePage`, `InfoCard`, dan `ItemCard` menggunakan `StatelessWidget`; dialog dan bottom sheet dikelola oleh framework dan tidak memerlukan state lokal pada kartu.

5. **`BuildContext`:** objek ini mewakili lokasi sebuah widget di dalam widget tree. Melalui konteks, widget dapat menemukan konfigurasi dari leluhurnya, seperti tema, navigator, atau `ScaffoldMessenger`. Metode `build(BuildContext context)` menerima konteks tersebut agar widget dapat membangun tampilan dan mengakses layanan yang tepat. Konteks sebaiknya tidak dipakai sembarangan setelah operasi asynchronous; proyek ini memeriksa `context.mounted` setelah menunggu dialog Logout.

6. **Hot reload dan hot restart:** hot reload menerapkan perubahan kode Dart ke aplikasi yang sedang berjalan, membangun ulang widget tree, dan umumnya mempertahankan state. Hot restart menjalankan ulang aplikasi dari `main` dan menghapus state dalam memori. Perubahan nilai `const` seperti warna `pine` atau `sage` dapat diterapkan melalui hot reload. Perubahan initializer variabel global atau field statis yang menyimpan state memerlukan hot restart; perubahan kode native memerlukan full restart. Lihat [panduan resmi Flutter tentang hot reload](https://docs.flutter.dev/tools/hot-reload).

### Pengungkapan Penggunaan AI — Tugas 7

**Tools:** OpenAI Codex di ChatGPT digunakan sebagai pendamping selama pengerjaan. Bagian yang dibantu AI:
- Saran palet warna hex (pine, sage, gold, ivory, ink, cream, soft mint) dan pemilihan ikon.
- Saran tata letak: kartu profil dengan avatar, grid 2 kolom, rasio kartu, dan posisi Logout.
- Pengecekan kesesuaian kode terhadap checklist dan rubrik tugas.
- Peninjauan README ini.

### Tugas 8

**1.**

| Metode | Perbedaan |
|---|---|
| `Navigator.push()` | Menambahkan halaman baru di atas halaman aktif. |
| `Navigator.pushReplacement()` | Mengganti halaman aktif dengan halaman baru. |
| `Navigator.pop()` | Menutup halaman teratas dan kembali ke halaman sebelumnya. |

Kartu **Tambah Experience** memakai `Navigator.push()`. Opsi **Home** pada drawer menutup drawer dan kembali ke halaman utama melalui `Navigator.pop()` sesuai susunan halaman yang dibuka. Dari formulir Experience, `Navigator.popUntil()` digunakan untuk kembali ke route pertama, yaitu Home.

**2.**

`Scaffold` menyediakan kerangka halaman yang menampung `AppBar`, `Drawer`, dan body. Pemakaian susunan yang sama di Home dan formulir membuat navigasi serta bagian atas halaman mudah dikenali. Contohnya, warna pine digunakan pada `AppBar` Home dan halaman Tambah Experience.

**3.**

`ListView` dipilih agar seluruh formulir dapat digulir saat layar sempit atau keyboard terbuka. `Padding` memberi ruang dari tepi layar, sedangkan `SizedBox` mengatur jarak antarkolom. Dengan begitu, tombol Simpan tetap dapat dicapai dengan menggulir.

**4.**

`GlobalKey<FormState>` memberi akses ke state Form. Setiap `validator` memeriksa nilai field dan mengembalikan pesan kesalahan atau `null`. Tombol Simpan memanggil `validate()` untuk menjalankan semua validator sebelum data diproses. Contohnya, organisasi yang hanya berisi spasi ditolak setelah `trim()`. `TextInputType.url` hanya membantu menampilkan papan ketik URL. Pengguna tetap dapat menempelkan teks yang tidak valid, sehingga URL harus diperiksa oleh validator.

### Pengungkapan Penggunaan AI — Tugas 8

**Tools:** OpenAI Codex di ChatGPT digunakan sebagai pendamping selama pengerjaan. Bagian yang dibantu AI:
- Memnyarankan validator seperti kolom wajib, batas karakter, URL thumbnail, tanggal mulai, dan tanggal selesai.
- Menjelaskan dan membantu membuat showDatePicker() dan FormField<DateTime> bekerja, termasuk pilihan tanggal selesai yang tidak boleh lebih awal dari tanggal mulai.
- Menambahkan pratinjau gambar dari URL thumbnail yang valid serta pesan jika gambar gagal dimuat.
- Membantu menghubungkan data Skill dan Experience yang disimpan selama sesi ke daftar Lihat Skills dan Lihat Experience.
- Pengecekan kesesuaian kode terhadap checklist dan rubrik tugas.

### Tugas 9

1. `@JsonSerializable(fieldRename: FieldRename.snake)` memusatkan aturan konversi JSON di model. Widget cukup membentuk objek `Experience`, lalu `ApiClient` memanggil `toJson()`. Contohnya, `startedAt` dikirim sebagai `started_at`, dengan converter yang menghasilkan tanggal `YYYY-MM-DD` sesuai format DRF. Ini mencegah bug ketika form mengirim `startedAt` dan backend menganggap `started_at` belum diisi. `@JsonKey(includeToJson: false)` membuat `id` tetap bisa dibaca dari respons tanpa ikut dikirim saat membuat entri, karena ID ditentukan oleh backend.

2. Future untuk daftar dibuat di `initState()` agar satu pembukaan layar memicu satu GET awal. Jika Future dibuat di `build()`, rebuild dapat mengulang request dan mengembalikan tampilan ke kondisi loading. Pada proyek ini, Future baru dibuat saat pengguna menekan Coba lagi atau menarik daftar untuk refresh. `ApiException` membawa status HTTP sehingga aplikasi dapat membedakan `401` yang memerlukan login ulang, `403` karena izin tidak cukup, dan kegagalan lain. Mengembalikan `null` akan menghilangkan informasi itu dan membuat kegagalan sulit dibedakan dari respons kosong.

3. `SessionAuthentication` menggunakan cookie sesi Django dan CSRF untuk operasi yang mengubah data. Ini sesuai dengan aplikasi web Django yang sudah memakai sesi browser. Flutter menggunakan `TokenAuthentication`: aplikasi memperoleh token saat login, menyimpannya di `AuthState`, lalu mengirim `Authorization: Token <key>` untuk operasi yang dilindungi. Backend tetap mendukung sesi untuk alur web. Kedua cara mengidentifikasi pengguna, sementara aturan akses di Django tetap menentukan siapa yang boleh menambah data.

4. Job `build` memakai workflow `very_good_workflows` untuk memasang dependensi, menjalankan tahap setup yang menghasilkan file model, mengecek format, menjalankan analyzer, dan menjalankan tes serta mengumpulkan coverage. Job `build_apk` berjalan setelah `build` lulus. Job itu memasang dependensi dan menghasilkan ulang kode model di runner-nya sendiri, membangun APK release dengan URL backend PWS, lalu mengunggahnya sebagai `app-release-apk`. File `*.g.dart` diabaikan oleh Git karena isinya bisa dihasilkan dari model sumber. Dengan menjalankan generator di lokal dan CI, kedua lingkungan mendapatkan file yang dibutuhkan untuk menganalisis, menguji, dan membangun aplikasi.

### Pengungkapan Penggunaan AI — Tugas 9

**Tools:** OpenAI Codex di ChatGPT digunakan sebagai pendamping selama pengerjaan. Bagian yang dibantu AI:
- Membantu mendiagnosis error analyzer dan memperbaiki penanganan `401` agar aplikasi langsung meminta login ulang tanpa menghapus isian formulir.
- Menyesuaikan widget test untuk alur daftar yang baru dan menambahkan tes `MockClient` untuk GET publik, POST dengan token, dan respons `401` serta `403`.
- Membantu memeriksa workflow GitHub Actions dan mengatur URL backend PWS untuk APK release.