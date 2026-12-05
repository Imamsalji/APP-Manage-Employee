# Aplikasi Penggajian Karyawan (Flutter) — Paket Dokumentasi

Paket dokumen ini dibuat untuk **vibe coding bertahap**: satu fase = satu sesi/prompt, selalu dengan konteks yang sama, dan tiap fase harus lulus checklist sebelum lanjut.

## Urutan dokumen

| No | File | Fungsi | Kapan dipakai |
|----|------|--------|---------------|
| 00 | `00_README_INDEX.md` | Panduan paket dokumen | Baca pertama |
| 01 | `01_WORKFLOW_ANALISIS.md` | Analisis alur bisnis & alur pengembangan | Pahami domain |
| 02 | `02_PRD.md` | Product Requirement Document | Acuan fitur & scope |
| 03 | `03_CLASS_DIAGRAM_DAN_DATABASE.md` | Class diagram, relasi, skema DB, indeks | Acuan model data |
| 04 | `04_ARSITEKTUR_DAN_ATURAN_CODING.md` | Arsitektur, struktur folder, aturan coding | Dilampirkan ke setiap prompt |
| 05 | `05_ROADMAP_FASE_DAN_PROMPT.md` | Tahapan pembuatan + template prompt per fase | Eksekusi coding |
| 06 | `06_AGENT_RULES.md` | Aturan wajib untuk AI coding agent | Paste di awal setiap sesi (atau simpan sebagai `CLAUDE.md` / `.cursorrules`) |
| 07 | `07_PROGRESS_TRACKER.md` | Catatan progres & keputusan | Update tiap akhir fase |

## Cara pakai (ringkas)

1. Buat project Flutter kosong, lalu salin semua file ini ke folder `docs/` di root project.
2. Salin isi `06_AGENT_RULES.md` ke `CLAUDE.md` (Claude Code) atau `.cursorrules` / rules tool vibe coding lain.
3. Mulai dari **Fase 0** di `05_ROADMAP_FASE_DAN_PROMPT.md`. Copy template prompt-nya, jalankan.
4. Setelah fase selesai: jalankan `flutter analyze` + `flutter test`, cek checklist fase, update `07_PROGRESS_TRACKER.md`, commit Git.
5. Baru lanjut fase berikutnya. **Jangan loncat fase.**

## Prinsip utama

- **Satu fase, satu tujuan.** Jangan minta AI mengerjakan 3 modul sekaligus.
- **Mesin hitung gaji = Dart murni + unit test.** Ini bagian paling rawan bug dan paling mahal kalau salah.
- **Uang = integer rupiah.** Tidak pernah `double`.
- **Semua list pakai pagination.** Ini kunci agar aplikasi kuat dengan data besar.
- **Dokumen adalah sumber kebenaran.** Kalau kode dan dokumen berbeda, perbarui dokumen dulu, baru kode.

## Catatan kritis di awal (baca sebelum mulai)

1. **Putuskan dulu: lokal (offline) atau multi-user (server).** Dokumen ini dirancang **offline-first dengan SQLite (Drift)** karena paling sederhana, cepat, dan murah. Jika nanti butuh banyak user/perangkat sinkron, layer *repository* sudah dipisah sehingga bisa diganti ke backend (mis. Supabase/Firebase/REST) tanpa menulis ulang UI. Jangan menambah backend di MVP.
2. **Perhitungan pajak (PPh 21) dan BPJS bisa berubah oleh regulasi.** Karena itu semua tarif/batas disimpan sebagai **data konfigurasi di database**, bukan di-hardcode. Nilai default di dokumen ini hanya titik awal; **verifikasi dengan regulasi/konsultan pajak terbaru sebelum dipakai untuk gaji sungguhan.**
3. **Jangan mulai dari UI cantik.** Urutan yang aman: database → mesin hitung (teruji) → baru layar. Terbalik = bug menumpuk.
4. **MVP tanpa fitur absensi harian, fingerprint, atau integrasi bank.** Absensi cukup rekap bulanan. Fitur lain masuk V2.
