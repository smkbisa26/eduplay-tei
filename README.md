Langkah 1: Buat Proyek & Jalankan Kode Database Supabase
Buka supabase.com, login, lalu klik New Project.

Isi nama proyek (misal: eduplay-smk), buat password database, pilih region Singapore (ap-southeast-1) agar cepat diakses dari Indonesia, lalu klik Create new project.

Setelah proyek siap, buka menu SQL Editor di sidebar kiri → klik New query.

Salin dan tempel seluruh kode SQL berikut, lalu klik Run:

SQL

Langkah 2: Ambil URL & Anon Key Supabase
Di dashboard Supabase, klik ikon Project Settings (gerigi di pojok kiri bawah).

Pilih menu API.

Salin dua nilai ini:

Project URL (contoh: [https://xyzabc.supabase.co](https://xyzabc.supabase.co))

anon / public key (string panjang berawalan eyJ...)

Langkah 3: Hubungkan index.html ke Supabase
Buka file index.html terakhir yang sudah Anda simpan, lalu ganti bagian IndexedDB Helper dan useEffect di dalam App() dengan kode koneksi Supabase berikut:

Ganti bagian INDEXEDDB HELPER (baris 45–75) dengan kode ini dan tempelkan URL serta Key Anda:

Langkah 4: Deploy ke Vercel (Online & Gratis)
Buat folder baru di PC Anda (misal: eduplay-smk) dan masukkan file index.html ke dalamnya.

Buat repositori baru di GitHub (misal: eduplay-smk), lalu unggah file index.html ke repositori tersebut.

Buka vercel.com → login dengan GitHub → klik Add New... → Project.

Pilih repositori eduplay-smk → klik Deploy (tidak perlu ubah pengaturan build karena ini HTML murni).

Dalam ±30 detik, Vercel akan memberikan link publik (contoh: [https://eduplay-smk.vercel.app](https://eduplay-smk.vercel.app)).

Urutan Pengujian Setelah Online
Login Admin (admin123) → masuk menu Bank Soal & Impor Word → pilih Mapel → unggah file .docx bergambar Anda → klik Simpan ke Bank Soal.

Login Siswa (1001 / 1234) dari HP → otomatis muncul mapel kelas X TEI → kerjakan latihan dan pastikan gambar tampil jelas.

Login Guru (guru123) → pilih Kelas & Mapel → cek Grafik Nilai, Medali, Jumlah Pengerjaan, lalu tes tombol Excel dan PDF A4.

