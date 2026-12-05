# 06 — Aturan Wajib untuk AI Coding Agent

> Salin file ini ke `CLAUDE.md` / `.cursorrules` / rules tool vibe coding Anda, atau tempel di awal setiap sesi.

## Konteks proyek
Aplikasi penggajian karyawan (Flutter, Dart 3, Riverpod, Drift/SQLite, go_router). Offline-first. Target ≥ 10.000 karyawan. Dokumen acuan ada di `docs/`.

## Dokumen yang harus dibaca sebelum bekerja
1. `docs/02_PRD.md` — scope & kebutuhan
2. `docs/03_CLASS_DIAGRAM_DAN_DATABASE.md` — model data (sumber kebenaran)
3. `docs/04_ARSITEKTUR_DAN_ATURAN_CODING.md` — arsitektur & aturan
4. `docs/05_ROADMAP_FASE_DAN_PROMPT.md` — scope fase aktif
5. `docs/07_PROGRESS_TRACKER.md` — status terakhir

## Aturan kerja (tidak boleh dilanggar)

### Scope
1. Kerjakan **hanya fase yang diminta**. Jangan menambah fitur, refactor, atau mengganti paket di luar scope.
2. Jika kebutuhan ambigu atau bertabrakan dengan dokumen, **tanya/laporkan dulu**, jangan menebak.
3. Jika perlu mengubah model data/dokumen, usulkan perubahan dokumennya terlebih dahulu.
4. Sebelum coding, tulis rencana singkat: file yang dibuat/diubah. Setelah selesai, daftar file yang berubah.

### Kualitas kode
5. Uang = `int` rupiah; persentase = basis poin; **tidak pernah `double`** untuk uang.
6. `domain/` dan `core/engine` bebas dari import Flutter/Drift.
7. Widget tidak memuat logika bisnis atau akses DB langsung.
8. Repository dan use case mengembalikan `Result<T>`; jangan lempar exception ke UI.
9. Semua daftar: pagination + `ListView.builder`. Tidak ada `select().get()` tanpa limit pada tabel transaksi.
10. Operasi tulis berantai memakai `transaction`. Pekerjaan berat berjalan di isolate.
11. Hak akses dan status periode divalidasi di use case.
12. Satu file ≤ ~300 baris; pecah bila lebih.
13. Tidak ada warna/ukuran hardcode; gunakan tema.
14. Jangan hardcode tarif pajak/BPJS; baca dari konfigurasi database.
15. Tidak ada `print`; gunakan `Logger`. Jangan log data pribadi.

### Verifikasi (wajib sebelum menyatakan selesai)
16. Jalankan `dart run build_runner build --delete-conflicting-outputs` bila mengubah tabel/DAO.
17. Jalankan `flutter analyze` → harus **0 issue**.
18. Jalankan `flutter test` → harus hijau. Tulis test baru untuk setiap logika baru.
19. Jangan menandai selesai jika ada test gagal; laporkan jujur apa yang belum beres.
20. Jangan menghapus atau melemahkan test agar lulus.

### Saat menemui bug
21. Reproduksi dengan test yang gagal dulu, perbaiki akar masalah dengan perubahan minimal, jangan menambal gejala.

### Gaya komunikasi
22. Jawab dalam Bahasa Indonesia, ringkas dan konkret.
23. Akhiri tiap tugas dengan laporan: **apa yang dikerjakan · file berubah · hasil analyze/test · hal yang perlu keputusan saya**.
24. Jika tidak yakin pada rumus pajak/BPJS, tandai `// TODO(verify-regulation)` dan beri tahu saya; jangan mengarang angka.

## Larangan keras
- Jangan mengganti state management, database, atau struktur folder tanpa persetujuan.
- Jangan menjalankan perintah destruktif (`rm -rf`, menghapus database pengguna, `git reset --hard`) tanpa konfirmasi.
- Jangan menambahkan dependensi baru tanpa menjelaskan alasannya.
- Jangan membuat data/nilai palsu di kode produksi (data dummy hanya di mode debug dan test).
