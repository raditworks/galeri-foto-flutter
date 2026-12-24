# GALERI FOTO

Aplikasi Galeri Foto merupakan proyek kelompok untuk memenuhi tugas mata kuliah Pemrograman Berorientasi Objek (DTI3019).

## Anggota Kelompok

| No. | Nama                        | NIM        | Peran                                   |
|-----|-----------------------------|------------|-----------------------------------------|
| 1   | [Raditya Syafi Wiyadi]      | [25090005] | Repo & Integrasi, Data & Halaman Galeri |
| 2   | [Anggun Mutia Naula Azahra] | [25090013] | Form & Dokumentasi                      |

## Teknologi yang Digunakan

- Flutter
- Dart
- Supabase
- Git dan GitHub

## Struktur Proyek

```text
galeri_foto/
├── lib/
│   ├── models/
│   ├── services/
│   │   └── photo_service.dart
│   ├── pages/
│   ├── app_info.dart
│   └── main.dart
├── supabase/
│   └── setup.sql
├── env.example.json
├── env.json
├── .gitignore
└── README.md
```

## Persiapan Supabase

1. Buat proyek baru melalui [Supabase](https://supabase.com).
2. Buka menu **SQL Editor**.
3. Jalankan skrip SQL yang tersedia pada folder `supabase/setup.sql`.
4. Pastikan tabel `photos` berhasil dibuat.
5. Pastikan kebijakan Row Level Security (RLS) sudah diterapkan.
6. Aktifkan Realtime sesuai konfigurasi proyek.
7. Buat bucket penyimpanan dengan nama `photos`.

## Konfigurasi env.json

Buat file `env.json` di folder utama proyek.

Contoh isi:

```json
{
  "SUPABASE_URL": "URL_SUPABASE_KAMU",
  "SUPABASE_ANON_KEY": "ANON_KEY_SUPABASE_KAMU"
}
```

Ganti nilai tersebut dengan URL dan anon/publishable key dari proyek Supabase milik kelompok.

**Catatan:** Jangan mengunggah `env.json` yang berisi kredensial asli ke repository publik. Gunakan `env.example.json` sebagai contoh konfigurasi.

## Cara Menjalankan Aplikasi

1. Pastikan Flutter dan Dart sudah terpasang.
2. Clone repository:

```bash
git clone [LINK_REPOSITORY]
```

3. Masuk ke folder proyek:

```bash
cd galeri_foto
```

4. Pasang seluruh dependensi:

```bash
flutter pub get
```

5. Pastikan file `env.json` sudah tersedia dan berisi konfigurasi Supabase yang benar.
6. Jalankan aplikasi sesuai konfigurasi pemuatan environment pada kode proyek:

```bash
flutter run
```

## Dependensi

Paket yang digunakan dalam proyek:

- `supabase_flutter`
- `image_picker`

## Kontributor

Proyek ini dikerjakan oleh dua mahasiswa Program Studi D-4 Teknik Informatika sebagai bagian dari tugas praktik kelompok pertemuan ke-13.
