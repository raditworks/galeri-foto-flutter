# Design System — Galeri Foto Kelompok 10

Dokumen ini menjadi referensi visual dan palet warna untuk tema **Teal–Cyan (Light / Soft White)** pada aplikasi Flutter Galeri Foto.

## Palet Warna (HEX)

| Peran | HEX | Pemakaian di UI |
| :--- | :--- | :--- |
| Primary (Teal utama) | `#0F766E` | AppBar utama, tombol aksi utama, focus ring |
| On Primary | `#FFFFFF` | Teks/ikon di atas primary |
| Primary Container | `#CCFBF1` | Chip jumlah foto, highlight ringan, FAB/tombol lembut |
| On Primary Container | `#042F2E` | Teks/ikon di atas primary container |
| Secondary (Cyan aksen) | `#0891B2` | Indikator aktif, link/ikon sekunder, aksen realtime |
| On Secondary | `#FFFFFF` | Teks/ikon di atas secondary |
| Secondary Container | `#CFFAFE` | Tint halus / badge pendukung |
| On Secondary Container | `#083344` | Teks di atas secondary container |
| Background / Scaffold | `#F4FBFB` | Latar belakang utama layar |
| Surface | `#FFFFFF` | Permukaan card foto, bottom sheet, dialog |
| Surface Variant | `#E6F4F5` | Kolom search, placeholder frame kosong |
| Outline / Border | `#CBE3E6` | Garis batas tipis kartu & input |
| Text Primary | `#132A2E` | Judul halaman, judul foto, teks utama |
| Text Secondary | `#526B70` | Hint, subtitle, metadata |
| Danger / Error | `#DC2626` | Tombol hapus foto, pesan error |
| On Danger | `#FFFFFF` | Teks/ikon di atas tombol merah |
| Success | `#0D9488` | Konfirmasi simpan / sinkron |

## Aturan Komponen & Kontras
- **Latar belakang & kartu:** Gunakan `#F4FBFB` (atau putih lembut `#F6FBFB`) untuk `Scaffold`, `#FFFFFF` untuk `Card` dengan border tipis `#CBE3E6` tanpa shadow berat agar foto tetap menjadi fokus utama.
- **Aksi bahaya (Hapus):** Tombol hapus foto dan tombol konfirmasi pada dialog wajib menggunakan `#DC2626` (`colorScheme.error`) agar tidak tertukar dengan aksi aman.
- **Input & pencarian:** Gunakan *fill* `#E6F4F5` / `#F1F9FA`, ikon prefix `#0891B2`, dan *focus border* `#0F766E`.
- **Implementasi kode:** Didefinisikan di fungsi `buildGalleryTheme()` pada `lib/main.dart` menggunakan Material 3 (`useMaterial3: true`).