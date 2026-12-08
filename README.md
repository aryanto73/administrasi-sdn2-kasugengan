# Sistem Administrasi Sekolah — SD Negeri 2 Kasugengan Kidul

Aplikasi web responsif untuk mengelola data guru, siswa, kelas, dashboard ringkasan, dan ekspor laporan CSV. Frontend menggunakan HTML/CSS/JavaScript; database dan autentikasi menggunakan Supabase.

## Isi paket
- `index.html` — aplikasi web.
- `config.js` — konfigurasi koneksi Supabase.
- `supabase/schema.sql` — struktur tabel, relasi, indeks, dan kebijakan keamanan awal.
- `README.md` — petunjuk pemasangan.

## A. Menyiapkan database gratis
1. Buat akun di https://supabase.com lalu buat project baru.
2. Simpan password database dengan aman.
3. Buka **SQL Editor** pada project Supabase.
4. Buka `supabase/schema.sql`, salin seluruh isinya, lalu jalankan (Run).
5. Buka **Project Settings → API**. Salin **Project URL** dan **anon/public key**.
6. Buka `config.js`; ganti `YOUR_SUPABASE_PROJECT_URL` dan `YOUR_SUPABASE_ANON_PUBLIC_KEY` dengan nilai dari Supabase.

> Gunakan hanya anon/public key di frontend. Jangan pernah menaruh `service_role` key di `config.js`, HTML, GitHub, atau tempat publik.

## B. Membuat akun administrator
1. Di Supabase, buka **Authentication → Users**.
2. Pilih **Add user** dan buat email serta password administrator.
3. Matikan sign-up publik di pengaturan Authentication bila tidak diperlukan.
4. Login ke aplikasi memakai akun yang dibuat.

## C. Menjalankan di komputer
Cara paling mudah: buka folder proyek menggunakan VS Code, pasang ekstensi Live Server, lalu pilih **Open with Live Server**. Alternatif: jalankan server lokal seperti `python -m http.server 8000` dari folder ini dan buka `http://localhost:8000`.

Jangan hanya membuka `index.html` lewat `file://` jika browser membatasi pemuatan skrip/CDN.

## D. Memasang online gratis
### Opsi GitHub Pages
1. Buat repository GitHub baru.
2. Upload `index.html` dan `config.js` (serta folder `supabase` untuk dokumentasi).
3. Buka **Settings → Pages**, pilih deploy dari branch `main` dan folder root.
4. Tunggu alamat website GitHub Pages aktif.

### Opsi Vercel
1. Upload proyek ke repository GitHub.
2. Login ke https://vercel.com, pilih **Add New → Project**, lalu impor repository.
3. Deploy. Karena ini website statis, tidak perlu build command atau output directory khusus.
4. Setiap perubahan pada repository akan dapat dideploy ulang.

## E. Fitur yang tersedia
- Login email/password melalui Supabase Auth.
- Dashboard jumlah guru, siswa, kelas, dan siswa laki-laki.
- Tambah, edit, hapus, dan cari data guru.
- Tambah, edit, hapus, dan cari data siswa.
- Tambah, edit, hapus, dan cari data kelas serta wali kelas.
- Ekspor rekap guru, siswa, dan kelas ke CSV (dapat dibuka dengan Microsoft Excel).
- Absensi siswa dengan QR Code unik, pemindaian kamera HP, pencatatan hadir, rekap harian, dan cetak kartu QR.

## F. Absensi QR Code
1. Jalankan ulang seluruh `supabase/schema.sql` di SQL Editor setelah mencadangkan data yang sudah ada. Perintah `ALTER TABLE` pada skrip menambahkan `qr_token` dan tabel `attendance`.
2. Tambahkan data siswa di menu Data Siswa.
3. Buka menu Absensi QR Siswa, pilih siswa, lalu klik Buat QR Code dan Cetak QR untuk membuat kartu.
4. Pada HP, buka website melalui HTTPS, login, pilih Absensi QR Siswa, izinkan akses kamera, lalu klik Mulai Kamera.
5. Pemindaian mencatat status Hadir dan waktu scan. Rekap yang disediakan saat ini adalah rekap harian; status Izin/Sakit/Alpa dapat dikembangkan melalui form koreksi/manual.

## G. Catatan keamanan dan penggunaan
- RLS diaktifkan untuk ketiga tabel.
- Kebijakan SQL contoh memberikan akses penuh kepada setiap akun yang sudah login. Untuk pemakaian resmi dengan beberapa operator, disarankan menambah role (admin/operator/kepala sekolah), membatasi kebijakan RLS berdasarkan role, dan mengaktifkan MFA untuk admin.
- Jangan masukkan data pribadi siswa sungguhan sebelum sekolah menyetujui tata kelola, akses, pencadangan, dan perlindungan datanya. Data siswa termasuk data pribadi; batasi akses hanya kepada petugas berwenang.
- Backup database secara berkala. Paket gratis Supabase/Vercel/GitHub dapat berubah batas pemakaian dan ketentuan sewaktu-waktu.
- Aplikasi ini adalah starter yang siap dikembangkan, bukan sistem produksi yang telah diaudit. Uji dengan data contoh terlebih dahulu.

## H. Pengembangan berikutnya
Fitur lanjutan yang dapat ditambahkan: impor Excel, cetak PDF dengan kop sekolah, pengelolaan akun operator dan hak akses, unggah foto/dokumen, kenaikan kelas, mutasi, alumni, absensi, serta arsip rapor.
