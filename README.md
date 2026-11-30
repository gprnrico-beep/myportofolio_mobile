
# myportofolio_mobile

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

### Tugas 7

**1. Jelaskan apa yang dimaksud dengan widget tree pada Flutter dan bagaimana hubungan induk-anak (parent-child) bekerja antar-widget!**

Widget tree adalah struktur yang menunjukkan hubungan antar-widget di Flutter. Widget disusun secara bertingkat, mulai dari widget induk (parent) sampai widget anak (child). Widget induk dapat mengatur tampilan dan posisi widget anaknya. Contohnya, `Scaffold` memiliki `AppBar` dan `body` sebagai bagian dari tampilannya.

**2. Sebutkan semua widget yang kamu gunakan dalam proyek ini dan jelaskan fungsinya masing-masing!**

Berikut widget yang digunakan dalam proyek ini beserta fungsinya:

- `MaterialApp`: Mengatur konfigurasi utama aplikasi, seperti tema dan halaman awal.
- `Scaffold`: Membuat struktur dasar halaman aplikasi.
- `AppBar`: Menampilkan bagian atas aplikasi beserta judul.
- `SingleChildScrollView`: Membuat halaman dapat di-scroll.
- `Column`: Menyusun widget secara vertikal.
- `Row`: Menyusun widget secara horizontal.
- `Expanded`: Membagi ruang yang tersedia secara fleksibel.
- `Padding`: Memberikan jarak di sekitar widget.
- `Text`: Menampilkan teks.
- `SizedBox`: Memberikan jarak atau ruang kosong antar-widget.
- `Card`: Menampilkan informasi dalam bentuk kartu.
- `Material`: Memberikan warna dan bentuk pada kartu tombol.
- `InkWell`: Membuat widget dapat menerima interaksi ketika ditekan.
- `Icon`: Menampilkan ikon.
- `SnackBar`: Menampilkan pesan sementara ketika tombol ditekan.
- `ScaffoldMessenger`: Mengatur dan menampilkan `SnackBar`.
- `MyHomePage`: Widget halaman utama portofolio.
- `InfoCard`: Widget buatan sendiri untuk menampilkan informasi profil, seperti NPM, nama, dan kelas.
- `ItemCard`: Widget buatan sendiri untuk menampilkan tombol menu portofolio.

**3. Apa fungsi dari widget MaterialApp? Jelaskan mengapa widget ini umumnya digunakan sebagai root widget pada aplikasi Flutter!**

`MaterialApp` berfungsi untuk mengatur konfigurasi utama aplikasi, seperti tema, navigasi, dan halaman awal. Widget ini biasanya menjadi root widget karena menjadi dasar bagi widget-widget lain yang digunakan dalam aplikasi.

**4. Jelaskan perbedaan antara StatelessWidget dan StatefulWidget! Kapan kita sebaiknya memilih StatelessWidget dan kapan harus menggunakan StatefulWidget?**

`StatelessWidget` adalah widget yang tampilannya tidak memiliki state yang berubah selama aplikasi berjalan. Sedangkan `StatefulWidget` adalah widget yang dapat menyimpan dan mengubah state sehingga tampilannya bisa diperbarui.

`StatelessWidget` cocok digunakan untuk tampilan yang relatif tetap, seperti kartu informasi profil. Sementara itu, `StatefulWidget` cocok digunakan untuk fitur yang membutuhkan perubahan data, seperti penghitung angka atau formulir interaktif.

**5. Apa itu BuildContext dan mengapa penting di Flutter? Bagaimana penggunaannya di dalam metode build?**

`BuildContext` adalah objek yang menunjukkan posisi sebuah widget di dalam widget tree. Dengan `BuildContext`, kita bisa mengakses informasi dari widget lain, seperti tema aplikasi.

Contohnya, pada proyek ini `BuildContext` digunakan untuk mengakses `ScaffoldMessenger` agar dapat menampilkan `SnackBar` ketika tombol ditekan.

**6. Jelaskan konsep hot reload di Flutter dan apa perbedaannya dengan hot restart! Kapan kita tidak bisa hanya mengandalkan hot reload dan harus melakukan hot restart atau full restart?**

Hot reload adalah fitur untuk melihat perubahan kode secara langsung tanpa harus menjalankan ulang aplikasi dari awal. Hot reload juga mempertahankan state aplikasi yang sedang berjalan.

Sedangkan hot restart akan menjalankan ulang aplikasi dari awal sehingga state sebelumnya akan direset. Hot reload biasanya digunakan ketika mengubah tampilan atau warna. Hot restart diperlukan ketika perubahan berkaitan dengan inisialisasi aplikasi. Full restart diperlukan jika perubahan membutuhkan proses build ulang, misalnya perubahan konfigurasi native atau plugin.


### Tugas 8


**1. Jelaskan bagaimana cara kerja `Navigator.push()`, `Navigator.pushReplacement()`, dan `Navigator.pop()` dalam navigasi Flutter. Metode apa yang kamu gunakan untuk navigasi dari tombol pada halaman utama? Bagaimana cara kembali ke halaman utama melalui Drawer?**

Dalam Flutter, `Navigator` digunakan untuk berpindah dari satu halaman ke halaman lainnya. Ada beberapa metode yang bisa digunakan, di antaranya `push()`, `pushReplacement()`, dan `pop()`.

`Navigator.push()` digunakan ketika kita ingin membuka halaman baru tanpa menghilangkan halaman sebelumnya. Jadi, pengguna masih bisa kembali ke halaman sebelumnya dengan menekan tombol Back.

`Navigator.pushReplacement()` digunakan untuk berpindah halaman sekaligus menggantikan halaman yang sedang dibuka. Sedangkan `Navigator.pop()` digunakan untuk menutup halaman yang sedang aktif dan kembali ke halaman sebelumnya.

Pada proyek ini, saya menggunakan `Navigator.push()` ketika pengguna menekan tombol Tambah Proyek dan Tambah Pengalaman di halaman Home. Saya juga menggunakan metode yang sama pada menu Add Project dan Add Experience di Drawer.

Untuk kembali ke halaman Home melalui Drawer, saya menggunakan `Navigator.pushReplacement()`. Dengan cara ini, halaman Home menjadi halaman yang aktif tanpa menumpuk halaman Home baru di atas halaman sebelumnya.

**2. Bagaimana cara memastikan setiap halaman Flutter memiliki struktur yang konsisten? Jelaskan peran `Scaffold`, `AppBar`, dan `Drawer` dalam menjaga konsistensi tersebut. Berikan contoh bagaimana kamu menggunakan tema warna yang sama pada beberapa halaman.**

Agar tampilan setiap halaman tetap konsisten, saya menggunakan struktur dasar yang sama, yaitu `Scaffold`, `AppBar`, dan `Drawer`.

`Scaffold` berfungsi sebagai kerangka utama halaman yang menampung bagian seperti AppBar, Drawer, dan body. `AppBar` digunakan untuk menampilkan judul halaman di bagian atas, sedangkan `Drawer` digunakan sebagai menu navigasi untuk berpindah halaman.

Dalam proyek ini, halaman Home, Tambah Proyek, dan Tambah Pengalaman sama-sama menggunakan `Scaffold` dan `LeftDrawer`. Dengan begitu, pengguna tidak perlu mempelajari cara navigasi yang berbeda di setiap halaman.

Saya juga menggunakan warna biru pada AppBar agar tampilan antarhalaman terlihat seragam. Warna utama aplikasi sendiri diatur melalui `ColorScheme.fromSeed()` pada `MaterialApp`.

**3. Jelaskan mengapa kamu memilih pendekatan layout tertentu untuk form yang kamu buat. Bagaimana penggunaan `Padding`, `SizedBox`, dan widget scroll membantu form tetap mudah digunakan pada layar dengan ruang terbatas?**

Pada halaman Tambah Pengalaman, saya menggunakan `Column` karena komponen form lebih mudah disusun secara berurutan dari atas ke bawah. Saya juga menggunakan `SingleChildScrollView` supaya pengguna tetap bisa melihat dan mengisi semua bagian form, terutama ketika layar memiliki ukuran yang kecil atau keyboard sedang terbuka.

Selain itu, saya menggunakan `Padding` untuk memberikan jarak antara form dan tepi layar agar tampilannya tidak terlalu rapat. `SizedBox` digunakan untuk mengatur jarak antarbagian, seperti antara judul, input, dan tombol simpan.

Menurut saya, penggunaan widget tersebut membuat form lebih rapi dan nyaman digunakan, karena pengguna bisa mengisi setiap bagian tanpa merasa tampilan terlalu penuh.

**4. Jelaskan peran `GlobalKey<FormState>`, `validator`, dan `FormState.validate()` dalam validasi form. Berikan contoh input yang ditolak oleh validator dan jelaskan mengapa validasi diperlukan meskipun sudah menggunakan keyboard atau input type yang sesuai.**

Pada form Tambah Pengalaman, saya menggunakan `GlobalKey<FormState>` untuk mengakses dan mengatur proses validasi pada widget `Form`.

Kemudian, `validator` digunakan untuk memeriksa apakah data yang dimasukkan pengguna sudah sesuai dengan ketentuan. Jika data tidak sesuai, validator akan menampilkan pesan kesalahan pada bagian input tersebut. Jika data sudah benar, validator akan mengembalikan `null`.

Sementara itu, `FormState.validate()` digunakan untuk menjalankan semua validator yang ada pada form. Pada proyek ini, ketika tombol Simpan Pengalaman ditekan, aplikasi akan memeriksa seluruh input menggunakan `_formKey.currentState!.validate()`. Jika semua data valid, aplikasi akan menampilkan data yang sudah diisi dalam sebuah `AlertDialog`.

Contohnya, jika nama pengalaman hanya diisi dengan spasi, data tersebut akan ditolak karena saya menggunakan `trim().isEmpty` untuk memeriksanya. Selain itu, tanggal selesai juga tidak boleh lebih awal daripada tanggal mulai.

Validasi tetap diperlukan meskipun kita sudah menggunakan keyboard atau tipe input tertentu. Hal ini karena keyboard hanya membantu pengguna memasukkan data, tetapi belum tentu menjamin bahwa data tersebut benar. Oleh karena itu, validasi diperlukan agar data yang dimasukkan benar-benar sesuai dengan aturan yang sudah ditentukan.

**5. Penggunaan AI**

Dalam mengerjakan tugas ini, saya menggunakan ChatGPT sebagai alat bantu untuk memahami instruksi, mempelajari beberapa widget Flutter, menyusun halaman form, dan membantu mencari penyebab kesalahan pada kode.

Saya juga menggunakan bantuan AI untuk memahami proses navigasi dan validasi form. Setelah mendapatkan arahan, saya menyesuaikan kode dengan proyek yang sudah dibuat sebelumnya, mempelajari fungsi setiap bagian, dan melakukan pengecekan menggunakan `flutter analyze` untuk memastikan tidak ada masalah pada kode.