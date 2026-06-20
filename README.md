# Template LaTeX Laporan Kerja Praktek (KP) - UDINUS

Template LaTeX ini dirancang untuk memudahkan mahasiswa Program Studi Sarjana
Teknik Informatika, Fakultas Ilmu Komputer, Universitas Dian Nuswantoro (UDINUS)
Semarang dalam menyusun Laporan Kerja Praktek (KP) sesuai dengan pedoman dan
standar fakultas.

## Fitur Utama

- **Standar Format Halaman**: Batas margin kertas sesuai standar
  (atas/bawah/kanan 3cm, kiri 3.5cm) dengan ukuran font 12pt dan spasi
  antar-baris (*linespread*) 1.5.
- **Manajemen Metadata**: Pengisian informasi dokumen terpusat seperti Judul,
  Nama, NIM, Dosen Pembimbing, Penyelia Lapangan, dan Tanggal Persetujuan.
- **Halaman Persetujuan Otomatis**: Generator halaman persetujuan instan lengkap
  dengan kolom tanda tangan Penyelia dan Pembimbing.
- **Gaya Halaman & Penomoran Konsisten**: Gaya halaman romawi untuk halaman
  depan (*front matter*) dan angka arab untuk isi dokumen (*main matter*).
  Posisi nomor halaman secara otomatis konsisten berada di **kanan atas**
  (termasuk halaman pertama daftar isi/gambar/tabel/lampiran).
- **Daftar Kustom Rapi**: Format daftar isi (*Table of Contents*), daftar
  gambar, daftar tabel, dan daftar lampiran dengan prefiks label otomatis
  (contoh: `Gambar 1.1.`, `Tabel 1.1.`, `Lampiran 1.`) dan vertical spacing yang
  disesuaikan secara proporsional.
- **Sitasi & Daftar Pustaka**: Menggunakan `biblatex` dengan backend `biber` dan
  gaya sitasi standar APA (*American Psychological Association*).

______________________________________________________________________

## Struktur Repositori

- `laporankp.cls`: Berkas kelas LaTeX utama yang berisi definisi gaya, tata
  letak, margin, paket pendukung, dan perintah khusus laporan.
- `main.tex`: Berkas LaTeX utama tempat menuliskan isi laporan, bab, dan konten
  terkait lainnya.
- `references.bib`: Berkas database bibliografi untuk menyimpan referensi/daftar
  pustaka.
- `images/`: Folder penyimpanan aset gambar, termasuk logo universitas
  (`logo.png`).

______________________________________________________________________

## Panduan Penggunaan

### 1. Konfigurasi Awal (Metadata)

Buka berkas `main.tex` dan sesuaikan metadata laporan Anda pada bagian awal
(*preamble*):

```latex
\title{Judul Laporan Kerja Praktek Anda}
\author{Nama Lengkap Anda}
\nim{NIM.Anda.Di.Sini}
\penyelia{Nama Penyelia Lapangan, gelar}
\pembimbing{Nama Dosen Pembimbing KP, gelar}
```

### 2. Mengisi Lembar Persetujuan

Anda dapat menentukan tanggal persetujuan pada perintah berikut di dalam isi
dokumen:

```latex
\lembarpersetujuan{Tanggal Pengesahan, contoh: 12 Juni 2026}
```

### 3. Lingkungan Kustom (Abstract & Kata Pengantar)

Tersedia lingkungan khusus untuk menuliskan abstrak dan kata pengantar:

```latex
\begin{abstrak}
  Teks abstrak laporan Anda di sini...

  \katakunci{kata kunci 1, kata kunci 2, dst}
\end{abstrak}

\begin{katapengantar}
  Teks kata pengantar Anda di sini...
\end{katapengantar}
```

### 4. Membuat Bab dan Sub-bab

Gunakan perintah bab standar LaTeX yang secara otomatis telah disesuaikan
formatnya menjadi huruf kapital tebal rata tengah:

```latex
\chapter{Pendahuluan}
\section{Latar Belakang}
\subsection{Identifikasi Masalah}
```

### 5. Tabel dan Gambar

Gunakan format standar berikut untuk menyertakan gambar atau tabel:

- **Gambar**:

  ```latex
  \begin{figure}
    \centering
    \includegraphics[width=4cm]{images/logo.png}
    \caption{Nama Caption Gambar}
    \label{fig:logo_udinus}
  \end{figure}
  ```

- **Tabel** (menggunakan lingkungan `longtable` untuk fleksibilitas halaman):

  ```latex
  \begin{longtable}{|c|l|}
    \caption{Nama Caption Tabel} \label{tab:contoh} \\
    \hline
    No & Judul \\
    \hline
    1  & Data Contoh \\
    \hline
  \end{longtable}
  ```

### 6. Lampiran

Untuk menyertakan lampiran di bagian akhir dokumen:

```latex
\begin{attachments}
  \attachment{Nama/Deskripsi Lampiran Pertama}
  [Detail penjelasan atau konten lampiran pertama]

  \attachment{Nama/Deskripsi Lampiran Kedua}
  [Detail penjelasan atau konten lampiran kedua]
\end{attachments}
```

______________________________________________________________________

## Persyaratan Sistem

Untuk dapat mengompilasi template ini dengan sukses, pastikan sistem Anda
memenuhi persyaratan berikut:

- **Distribusi LaTeX**: TeX Live (disarankan versi terbaru), MiKTeX, atau MacTeX
  (lengkap dengan paket-paket standar).
- **Mesin Kompilasi**: `pdflatex` (pdfTeX).
- **Pemroses Bibliografi**: `biber` (wajib untuk pemrosesan daftar
  pustaka/sitasi `biblatex` bergaya APA).
- **Paket LaTeX Utama** (biasanya terpasang otomatis pada instalasi distribusi
  LaTeX lengkap):
  - `newtx` (untuk font *Times New Roman* alternatif)
  - `tocloft` (untuk kustomisasi daftar isi/tabel/gambar)
  - `datetime2` & `datetime2-bahasai` (untuk format tanggal lokal bahasa
    Indonesia)
  - `biblatex` (untuk daftar pustaka)
  - `longtable` (untuk tabel multi-halaman)
- **Utilitas Tambahan** (opsional): `latexmk` (untuk otomatisasi kompilasi
  berulang).

______________________________________________________________________

## Cara Kompilasi

Direkomendasikan menggunakan aplikasi pembantu kompilasi LaTeX seperti `latexmk`
untuk memastikan seluruh referensi silang (cross-reference) dan daftar
isi/tabel/gambar terbuat dengan sempurna.

### Menggunakan `latexmk` (Direkomendasikan)

Jalankan perintah berikut di terminal repositori Anda:

```bash
latexmk -pdf -interaction=nonstopmode main.tex
```

### Menggunakan `pdflatex` & `biber` secara manual

Jika tidak memiliki `latexmk`, Anda dapat melakukan kompilasi manual berurutan
dengan langkah berikut:

```bash
# Kompilasi pertama untuk menghasilkan berkas bantu aux/toc/lof/lot
pdflatex main.tex

# Kompilasi sitasi/daftar pustaka menggunakan biber
biber main

# Kompilasi ulang untuk memasukkan daftar pustaka dan referensi silang
pdflatex main.tex
pdflatex main.tex
```
