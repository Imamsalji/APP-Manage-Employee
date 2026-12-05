# 05 — Roadmap Fase & Template Prompt

Setiap fase = **satu sesi vibe coding**. Jangan gabungkan fase. Jangan loncat.

## Cara memakai template prompt

Awali **setiap sesi baru** dengan prompt pembuka ini:

```text
Kamu adalah senior Flutter engineer. Kita membangun aplikasi penggajian karyawan.
Baca dan patuhi dokumen di folder docs/: 02_PRD.md, 03_CLASS_DIAGRAM_DAN_DATABASE.md,
04_ARSITEKTUR_DAN_ATURAN_CODING.md, dan 06_AGENT_RULES.md.
Cek 07_PROGRESS_TRACKER.md untuk melihat status terakhir.
Hari ini kita mengerjakan FASE <N>. Kerjakan HANYA scope fase tersebut.
Sebelum menulis kode, tulis rencana singkat (file yang akan dibuat/diubah).
Setelah selesai, jalankan flutter analyze & flutter test, lalu laporkan hasilnya.
```

Lalu tempel **blok prompt fase** di bawah.

---

## Ringkasan Fase

| Fase | Nama | Output utama | Estimasi |
|------|------|--------------|----------|
| 0 | Setup & fondasi | Project, tema, router, lint, util dasar | 0,5 hari |
| 1 | Database & core | Semua tabel Drift, migrasi, seed, DAO dasar | 1–2 hari |
| 2 | Master organisasi | Perusahaan, Departemen, Jabatan | 1 hari |
| 3 | Karyawan | CRUD + search + pagination | 2 hari |
| 4 | Komponen gaji | Master komponen + penetapan per karyawan | 1–2 hari |
| 5 | Absensi & lembur | Rekap bulanan & input lembur | 1 hari |
| 6 | Kasbon | Pinjaman & cicilan | 1 hari |
| 7 | Mesin hitung | PayrollEngine + kalkulator + unit test | 2–3 hari |
| 8 | Periode & slip | Generate, review, approve, bayar | 2–3 hari |
| 9 | Output | PDF slip, Excel, CSV bank | 1–2 hari |
| 10 | Dashboard & laporan | Statistik, grafik, laporan | 1–2 hari |
| 11 | Auth & audit | Login, role guard, audit log | 1–2 hari |
| 12 | Backup & rilis | Backup/restore, import, performa, polish | 2 hari |

---

## FASE 0 — Setup & Fondasi

**Tujuan:** project siap, konvensi terpasang.

**Scope:**
- `flutter create` (nama paket: `gaji_ku`), struktur folder sesuai dokumen 04 §2.
- Tambah paket: `flutter_riverpod`, `drift`, `drift_flutter`/`sqlite3_flutter_libs`, `go_router`, `intl`, `path_provider`, dev: `drift_dev`, `build_runner`, `mocktail`.
- `analysis_options.yaml` sesuai §3.7.
- Tema Material 3 (terang & gelap) + token warna.
- `Result`, `AppException`, `Money`, `Logger`, format tanggal Indonesia.
- Router dengan `AppShell` (NavigationBar 5 tab, isi placeholder).
- Widget dasar: `EmptyState`, `ErrorState`, `LoadingSkeleton`, `ConfirmDialog`.

**Prompt:**
```text
FASE 0. Siapkan project Flutter sesuai 04_ARSITEKTUR_DAN_ATURAN_CODING.md.
Buat struktur folder, tema Material 3 (light/dark), router dengan 5 tab placeholder,
util Result/AppException/Money/Logger, dan widget dasar (EmptyState, ErrorState,
LoadingSkeleton, ConfirmDialog). Tambah unit test untuk Money.percentBp & Money.format.
Gunakan `flutter pub add` untuk semua paket. Jangan buat fitur lain.
```

**Selesai jika:**
- [ ] App jalan, 5 tab bisa dipindah.
- [ ] Test `Money` hijau (termasuk pembulatan half-up).
- [ ] `flutter analyze` 0 issue.

---

## FASE 1 — Database & Core

**Tujuan:** seluruh skema dari dokumen 03 ada dan teruji.

**Scope:**
- Semua tabel & enum (doc 03 §2–3), unique constraint & indeks (§6).
- `AppDatabase` dengan `PRAGMA foreign_keys = ON`, `schemaVersion = 1`.
- Seed: BPJS default, PTKP, pengaturan default (`work_days_per_month`, dsb.).
- Provider database global.
- **Belum ada UI.**

**Prompt:**
```text
FASE 1. Implementasikan semua tabel Drift persis seperti 03_CLASS_DIAGRAM_DAN_DATABASE.md
(termasuk enum, unique, index, FK). Aktifkan foreign keys. Buat seed BPJS/PTKP/AppSetting.
Tulis repository test dengan database in-memory yang memverifikasi: unique constraint,
FK RESTRICT, dan seed terisi. Jangan buat UI.
```

**Selesai jika:**
- [ ] Test unique & FK lulus.
- [ ] `build_runner` sukses.
- [ ] Tidak ada kolom uang bertipe real/double.

---

## FASE 2 — Master Organisasi

**Scope:** Profil Perusahaan (form tunggal), CRUD Departemen, CRUD Jabatan (terikat departemen), validasi kode unik, nonaktifkan (bukan hapus).

**Prompt:**
```text
FASE 2. Buat fitur company, department, position (domain/data/presentation) sesuai dokumen 04.
Layar: S-06 (list + dialog form) dan form profil perusahaan di Pengaturan.
Repository abstract + impl Drift + Notifier Riverpod. Semua list pakai PagedListView.
Test repository: kode departemen unik, tidak bisa hapus departemen yang punya jabatan.
```

**Selesai jika:** CRUD berjalan; nonaktifkan mempertahankan relasi; test hijau.

---

## FASE 3 — Karyawan

**Scope:** FR-EMP-01…04. Daftar (search nama/NIK, filter departemen/status, infinite scroll 50/halaman), detail (tab), form (validasi: NIK unik, gaji pokok > 0, tanggal valid), nonaktifkan, `SalaryHistory` otomatis saat gaji pokok berubah.

**Prompt:**
```text
FASE 3. Implementasikan fitur employee penuh (FR-EMP-01 s.d. 04). Gunakan pagination
(limit 50) dan search prefix pada nama/kode. Form dengan MoneyField dan validasi.
Saat gaji pokok berubah, tulis SalaryHistory dalam satu transaction.
Buat script/seed debug yang bisa mengisi 10.000 karyawan dummy (hanya mode debug)
untuk menguji performa list. Test repository: pagination, search, unique code, soft delete.
```

**Selesai jika:**
- [ ] 10.000 dummy: halaman pertama muncul cepat, scroll mulus.
- [ ] Karyawan dengan slip nantinya tidak bisa dihapus (sudah soft delete).
- [ ] Test hijau.

---

## FASE 4 — Komponen Gaji

**Scope:** FR-COMP-01…04. Master komponen (EARNING/DEDUCTION, fixed/percent, taxable, bpjsBase), penetapan ke karyawan (override, tanggal mulai/akhir), tampil di tab detail karyawan.

**Prompt:**
```text
FASE 4. Buat fitur component (master) dan penetapan EmployeeComponent di detail karyawan.
Aturan: komponen persen dihitung dari gaji pokok dengan Money.percentBp; override
nominal/persen per karyawan; rentang tanggal tidak boleh tumpang tindih untuk komponen
yang sama. Tambahkan use case ResolveEmployeeComponents(employeeId, period) yang
mengembalikan daftar komponen aktif + nilai rupiah. Unit test use case ini.
```

**Selesai jika:** komponen aktif pada periode tertentu ter-resolve benar (uji batas tanggal).

---

## FASE 5 — Absensi & Lembur

**Scope:** FR-ATT-01…02. Rekap bulanan per karyawan (hadir, sakit, izin, cuti, alpa), input lembur (menit + pengali), daftar per periode dengan pagination.

**Prompt:**
```text
FASE 5. Buat fitur attendance (AttendanceSummary) dan overtime (OvertimeEntry).
Validasi: total hari tidak melebihi hari dalam bulan, menit lembur > 0,
unique (employee, year, month). Pastikan data tidak bisa diubah bila periode payroll
untuk bulan itu berstatus approved/paid — gunakan PeriodGuard (buat jika belum ada).
Test PeriodGuard dan validasi.
```

---

## FASE 6 — Kasbon

**Scope:** FR-LOAN-01…03. Buat kasbon, jadwal cicilan, sisa saldo, status; **pemotongan otomatis dilakukan di Fase 8**, di fase ini hanya model, UI, dan fungsi `LoanScheduler`.

**Prompt:**
```text
FASE 6. Buat fitur loan: form kasbon (principal, tenor, installmentAmount), daftar,
detail dengan jadwal. Buat LoanScheduler (Dart murni) yang menghitung cicilan bulan
tertentu: cicilan terakhir = sisa saldo bila < installmentAmount; tidak pernah negatif.
Unit test minimal 6 kasus termasuk cicilan terakhir kecil dan pelunasan lebih awal.
```

---

## FASE 7 — Mesin Hitung Gaji (INTI, paling kritis)

**Tujuan:** logika hitung **murni, deterministik, teruji**. Belum ada UI.

**Scope:**
- Input/Output immutable: `PayrollInput`, `PayrollResult`, `PayslipLine`.
- `ProrataCalculator`, `OvertimeCalculator`, `BpjsCalculator`, `TaxCalculator` (interface) + `NoTax`, `TerTax`, `ManualTax`.
- `PayrollEngine.calculate(input)` mengikuti rumus 01_WORKFLOW §A.4.

**Prompt:**
```text
FASE 7. Implementasikan PayrollEngine dan semua kalkulator sebagai Dart murni di
features/payroll/domain/engine (tanpa import Flutter/Drift). Ikuti rumus & pembulatan di
01_WORKFLOW_ANALISIS.md §A.4 dan aturan Money di dokumen 04.
Tulis dulu tabel kasus uji (min. 15 kasus) di test/unit/payroll_engine_test.dart:
sederhana, tunjangan persen, lembur, alpa, prorata masuk tgl 20, resign tengah bulan,
di atas cap BPJS, kasbon, gaji bersih negatif (hasHasWarning), mode pajak none/ter/manual,
dan idempotensi (hitung 2x hasil sama). Setiap kasus berisi komentar hitungan manual.
Jangan sentuh UI atau database.
```

**Selesai jika:**
- [ ] ≥ 15 kasus uji hijau, cakupan engine ≥ 90%.
- [ ] Hasil dicocokkan dengan Excel pada 5 skenario sampel.
- [ ] Tidak ada `double` di folder engine (cek dengan grep).

> **Catatan kritis:** jangan lanjut ke Fase 8 sebelum fase ini benar-benar hijau. Hampir seluruh bug serius payroll berasal dari sini.

---

## FASE 8 — Periode & Slip Payroll

**Scope:** FR-PAY-01…07. Daftar & buat periode, `GeneratePayrollUseCase` (ambil data per chunk 200 karyawan → engine → simpan Payslip+Items dalam transaction), progress UI, detail periode, daftar slip, detail slip, penyesuaian manual, approve/bayar/batal approve (Admin + alasan), pemotongan cicilan kasbon, penguncian.

**Prompt:**
```text
FASE 8. Implementasikan alur payroll lengkap (FR-PAY-01..07) sesuai state machine di
01_WORKFLOW_ANALISIS.md §A.3. GeneratePayrollUseCase: ambil karyawan aktif per chunk 200,
kumpulkan input (komponen, absensi, lembur, kasbon, penyesuaian), jalankan PayrollEngine
di isolate, simpan hasil dengan transaction; hitung ulang menghapus slip lama periode itu
lalu menulis ulang (idempoten). Emit progress (Stream). Approve/Pay memakai PeriodGuard
dan menulis AuditLog. Cicilan kasbon dibuat sebagai LoanInstallment saat CALCULATED dan
dikunci saat APPROVED. Test use case: transisi status valid/invalid, idempotensi,
rollback saat error di tengah, penolakan edit pada approved/paid.
```

**Selesai jika:**
- [ ] 10.000 karyawan dummy: generate selesai, UI tidak freeze, progress terlihat.
- [ ] Hitung ulang 2× → total sama persis.
- [ ] Periode PAID menolak semua perubahan (diuji di lapisan use case).

---

## FASE 9 — Output (PDF, Excel, Bank)

**Scope:** FR-OUT-01, 03, 04 (P0); 02, 05 (P1 bila sempat).

**Prompt:**
```text
FASE 9. Buat PayslipPdfService (layout rapi: logo & data perusahaan, identitas karyawan,
tabel pendapatan & potongan dari PayslipItem, gaji bersih, footer), tombol Bagikan (share_plus)
dan Cetak/Preview (printing). Buat ExportService: rekap periode ke .xlsx dan CSV bank generik
(kode karyawan, nama, bank, no rekening, nominal). Generate PDF massal di isolate dengan progress.
Test: ExportService menghasilkan jumlah baris sesuai dan total sama dengan periode.
```

---

## FASE 10 — Dashboard & Laporan

**Scope:** FR-RPT-01…04. Kartu statistik, grafik tren 6 bulan (library grafik ringan, mis. `fl_chart`), laporan per departemen, BPJS & PPh21, biaya perusahaan; semua agregasi lewat **query SQL `SUM/GROUP BY`**, bukan memuat semua slip ke memori.

**Prompt:**
```text
FASE 10. Buat dashboard (S-02) dan laporan (S-14). Gunakan query agregasi Drift (SUM, GROUP BY)
— dilarang memuat seluruh slip ke memori. Tambahkan ekspor laporan ke Excel.
Test repository laporan dengan data seed berukuran sedang yang totalnya diketahui.
```

---

## FASE 11 — Auth, Role, Audit

**Scope:** FR-AUTH-01…03, FR-SET-03. Login (hash+salt), session provider, guard route per role, `PermissionGuard` di use case sesuai matriks PRD §7, manajemen pengguna, layar audit log (keyset pagination).

**Prompt:**
```text
FASE 11. Implementasikan auth lokal (salt+hash), role & PermissionGuard sesuai matriks di
02_PRD.md §7. Terapkan guard di go_router DAN di tiap use case sensitif (generate, approve,
pay, ubah tarif, kelola pengguna). Buat layar manajemen pengguna & audit log.
Pengguna admin pertama dibuat lewat layar setup awal. Test: tiap role ditolak/diizinkan benar.
```

---

## FASE 12 — Backup, Import, Performa, Rilis

**Scope:** FR-SET-04, FR-EMP-06, FR-ATT-03, optimasi, polish.

**Prompt:**
```text
FASE 12. Tambahkan backup & restore (salin file DB + verifikasi integritas, konfirmasi
sebelum restore), import karyawan & absensi dari Excel dengan validasi per baris dan laporan
error, profiling performa (cek waktu halaman pertama & generate 10.000), perbaikan UI
(empty/error state, aksesibilitas), ikon & nama aplikasi, build release.
Tulis README pemakaian. Jalankan checklist Kriteria Penerimaan MVP di 02_PRD.md §8.
```

---

## Prompt Perbaikan Bug (pakai saat ada masalah)

```text
Ada bug: <deskripsi + langkah reproduksi + hasil seharusnya vs sebenarnya>.
Langkah:
1) Tulis test yang GAGAL dan mereproduksi bug (jangan ubah kode produksi dulu).
2) Cari akar masalah, jelaskan singkat.
3) Perbaiki dengan perubahan minimal; jangan refactor di luar bug ini.
4) Pastikan test baru + semua test lama hijau dan flutter analyze 0 issue.
5) Sebutkan file yang diubah.
```

## Prompt Review Akhir Fase

```text
Review fase <N> terhadap Definition of Done (dokumen 04 §7) dan kriteria "Selesai jika" fase ini.
Cari: pelanggaran aturan coding, logika bisnis di widget, query tanpa pagination, double untuk uang,
state loading/error/empty yang hilang, dan test yang kurang. Berikan daftar temuan berprioritas,
jangan langsung mengubah kode.
```
