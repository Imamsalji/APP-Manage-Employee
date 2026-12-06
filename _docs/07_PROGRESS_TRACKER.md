# 07 — Progress Tracker

> Update di akhir setiap fase. AI agent wajib membaca file ini di awal sesi.

## Status Fase

| Fase | Nama | Status | Tanggal selesai | Tag Git | Analyze | Test |
|------|------|--------|-----------------|---------|---------|------|
| 0 | Setup & fondasi | ✅ Selesai | 2026-12-04 | – (belum repo Git) | 0 issue | 13 lulus |
| 1 | Database & core | ✅ Selesai | 2026-12-04 | – (belum repo Git) | 0 issue | 20 lulus |
| 2 | Master organisasi | ✅ Selesai | 2026-12-04 | – (belum repo Git) | 0 issue | 26 lulus |
| 3 | Karyawan | ✅ Selesai | 2026-12-05 | – (belum repo Git) | 0 issue | 35 lulus |
| 4 | Komponen gaji | ✅ Selesai | 2026-12-05 | – (belum repo Git) | 0 issue | 49 lulus |
| 5 | Absensi & lembur | ✅ Selesai | 2026-12-05 | – (belum repo Git) | 0 issue | 63 lulus |
| 6 | Kasbon | ✅ Selesai | 2026-12-05 | – (belum repo Git) | 0 issue | 70 lulus |
| 7 | Mesin hitung gaji | ✅ Selesai | 2026-12-05 | – (belum repo Git) | 0 issue | 89 lulus |
| 8 | Proses payroll & approval | ✅ Selesai | 2026-12-05 | – (belum repo Git) | 0 issue | 95 lulus |
| 9 | Slip & ekspor | ✅ Selesai | 2026-12-05 | – (belum repo Git) | 0 issue | 98 lulus |
| 10 | Dashboard & laporan | ✅ Selesai | 2026-12-05 | – (belum repo Git) | 0 issue | 101 lulus |
| 11 | Auth & audit | ✅ Selesai | 2026-12-06 | – (belum repo Git) | 0 issue | 115 lulus |
| 12 | Backup & rilis | ⬜ Belum | | | | |

Legenda: ⬜ Belum · 🟨 Berjalan · ✅ Selesai · ❌ Terblokir

## Fase Aktif
- **Fase:** 12 — Backup & rilis (berikutnya)
- **Fokus hari ini:** Fase 11 selesai — auth lokal (salt+hash), role/PermissionGuard, guard router + use case sensitif, setup admin awal, manajemen pengguna, audit log.
- **Terakhir berhenti di:** Fase 11 ✅. Auth/audit siap; lanjut backup & rilis di Fase 12.

## Keputusan Teknis (Decision Log)

| Tanggal | Keputusan | Alasan | Dampak |
|---------|-----------|--------|--------|
| 2026-12-04 | Flutter 3.50.1 / Dart 3.14.0; import UI memakai `package:material_ui/material_ui.dart` | Template resmi Flutter 3.50 sudah memakai `material_ui`; `package:flutter/material.dart` dideprecate sejak 3.47 | Semua kode UI baru memakai `material_ui` |
| 2026-12-04 | File `*.g.dart` dihasilkan oleh `build_runner` dan perlu ikut disimpan saat repo Git dibuat | Agar build tetap jalan tanpa menjalankan codegen; codegen deterministik | Jalankan `dart run build_runner build` setiap kali skema tabel berubah |
| 2026-12-04 | Enum di DB disimpan sebagai teks persis dokumen 03 (`TK0`, `paid_off`, `absence_deduction`) lewat `DbEnumConverter` | Dokumen 03 adalah sumber kebenaran model data; nama identifier Dart tetap camelCase | Tambah converter baru bila ada enum dengan nilai berbeda dari nama Dart |
| 2026-12-04 | Daftar memakai `PagedAsyncNotifier` + `PagedListView` dengan ukuran halaman 50 | Mengikuti aturan pagination dokumen 04; siap untuk data besar | Notifier fitur hanya perlu mengimplementasikan `loadPage` |
| 2026-12-04 | UI Fase 2 memakai nonaktifkan, bukan hapus; repository tetap menyediakan `delete` dengan guard relasi | Scope Fase 2 menyebut nonaktifkan; guard hapus diuji untuk integritas FK | Aksi hapus belum ditampilkan sampai alur penghapusan aman disepakati |
| 2026-12-04 | Unggah logo perusahaan ditunda; `logoPath` tetap disimpan di model/DB | Perlu dependency file picker di luar scope Fase 2 | FR-ORG-01 terpenuhi sebagian; lihat Isu Terbuka No. 4 |
| 2026-12-05 | Daftar karyawan default memfilter status **aktif**; filter bisa diubah ke nonaktif/semua | FR-EMP-04 memakai soft delete, sehingga karyawan nonaktif tidak boleh memenuhi daftar utama | Query tetap memakai index `(is_active, join_date)` dan pagination 50 |
| 2026-12-05 | Pencarian memakai prefix `nama%` atau `NIK%` dengan `lower()` | Sesuai permintaan Fase 3 dan tetap ramah index untuk data besar | Pencarian di tengah kata tidak didukung pada fase ini |
| 2026-12-05 | Gaji awal juga dicatat sebagai `SalaryHistory` (old = 0) saat karyawan dibuat | FR-EMP-05 membutuhkan riwayat lengkap sejak masuk | Riwayat awal memakai tanggal masuk dan alasan "Gaji awal" |
| 2026-12-05 | Perubahan gaji pokok + `SalaryHistory` ditulis dalam satu transaksi Drift | Mencegah slip/gaji berubah tanpa jejak audit | Update field lain tidak menulis riwayat; alasan dan tanggal efektif opsional |
| 2026-12-05 | Nonaktifkan karyawan hanya mengubah `is_active` (soft delete); tidak ada hard delete di UI | FR-EMP-04 dan menjaga integritas relasi payroll historis | Karyawan dapat diaktifkan kembali dari halaman detail |
| 2026-12-05 | Seeder 10.000 karyawan dummy hanya tersedia saat `kDebugMode` | Alat uji performa tidak boleh ikut rilis produksi | Tombol muncul di menu debug daftar karyawan; data dummy tidak menulis riwayat gaji |
| 2026-12-05 | Komponen persen dihitung dari gaji pokok via `Money.percentBp(baseSalary, bp)` (100 bp = 1%) | Konsisten dengan aturan uang basis poin dokumen 04 | Override persen per karyawan juga memakai basis poin |
| 2026-12-05 | Override nominal/persen per karyawan hanya berlaku bila nilai > 0; nilai 0 berarti pakai default komponen | Sederhana untuk form dan tidak ambigu | Nilai default 0 pada komponen tetap valid (komponen "kosong") |
| 2026-12-05 | Rentang tanggal assignment komponen tidak boleh overlap untuk pasangan karyawan+komponen yang sama | Mencegah dua nilai aktif pada periode yang sama | Validasi di repository; overlap dicek inklusif (tanggal mulai/akhir sama dianggap bentrok) |
| 2026-12-05 | `ResolveEmployeeComponents` adalah use case pure (Dart murni, repo abstrak) dengan helper static `resolveAssignments` untuk unit test | Mudah diuji tanpa DB dan siap dipakai PayrollEngine fase 7 | Resolve menyaring assignment aktif pada bulan periode dan komponen master aktif |
| 2026-12-05 | `PeriodGuard` memblokir perubahan attendance/overtime saat periode payroll bulan itu `approved`/`paid` | FR fase 5 membutuhkan data terkunci setelah approve/bayar | Guard dipanggil di repository sebelum tulis/hapus; periode belum ada tetap boleh diubah |
| 2026-12-05 | Rekap absensi disimpan dengan upsert logis (update jika key employee+year+month sudah ada) | Unique key tetap terjaga dan UX form simpan ulang tetap aman | Validasi total hari <= jumlah hari kalender bulan dan nilai tidak negatif |
| 2026-12-05 | `LoanScheduler` adalah service Dart murni: cicilan = min(sisa, cicilan normal), tidak pernah negatif; cicilan terakhir = sisa saldo | Aturan Fase 6 dan siap dipakai mesin payroll | `buildSchedule` berhenti saat saldo habis (pelunasan lebih awal) |
| 2026-12-05 | Kasbon baru disimpan dengan `remainingBalance = principal` dan status `active` | Sisa saldo awal sama dengan pokok pinjaman | Pelunasan manual ditandai lewat aksi "Tandai lunas" (set sisa 0, status paid_off) |
| 2026-12-05 | PayrollEngine/kalkulator fase 7 adalah Dart murni (`domain/engine`) tanpa import Flutter/Drift | Sesuai aturan fase 7 dan memudahkan unit test | Input komponen sudah berupa nilai rupiah final; resolver komponen (fase 4) tetap sumber resolve persen/override |
| 2026-12-05 | Potongan absensi dihitung dari gaji pokok: `round(baseSalary/workDays) * absentDays` (half-up) | Sesuai rumus A.4 (potongan alpa = hari alpa × gaji pokok/hari kerja) | workDays/absentDays <= 0 aman (hasil 0) |
| 2026-12-05 | Saat potongan melebihi bruto, cicilan kasbon dibatasi agar net tidak negatif dan `hasWarning=true` | Sesuai BR-07/permintaan kasus negatif | Pesan warning disimpan di hasil engine |
| 2026-12-05 | Generate payroll idempoten: hapus slip+item+cicilan kasbon periode lalu tulis ulang dalam 1 transaksi DB | Aman dihitung ulang (FR-PAY-03) dan tidak duplikat | Saldo kasbon direcompute dari total loan_installments setelah replace |
| 2026-12-05 | Cicilan kasbon dibuat sebagai `loan_installments` saat generate (CALCULATED) dan `paidAt` diisi saat approve | Sesuai kebutuhan fase 8 (terkunci saat approved) | Periode approved/paid ditolak oleh guard/use case/repo |
| 2026-12-05 | Approve/pay menulis `audit_logs` (action approve/pay) | FR-PAY-06 / BR-09 | Actor user id wajib; approve hanya dari CALCULATED, pay hanya dari APPROVED |
| 2026-12-05 | PDF slip dibuat oleh `PayslipPdfService` (Dart murni, `pdf` package); massal per slip via `Isolate.run` + callback progress | FR-RPT-01/02, kebutuhan fase 9 | Preview/cetak/bagikan via `printing`/`share_plus`; logo file belum di-load (path disimpan saja) |
| 2026-12-05 | Ekspor rekap `.xlsx` dan CSV bank generik oleh `ExportService` (Dart murni) | FR-RPT-03/04 | CSV kolom: kode_karyawan,nama,bank,no_rekening,nama_rekening,nominal |
| 2026-12-05 | Dashboard/laporan memakai query agregasi Drift `customSelect` (COUNT/SUM/GROUP BY), bukan memuat seluruh slip ke memori | FR-RPT-01/02/03/04, kebutuhan fase 10 | Tren 6 periode terakhir dari agregasi payroll_periods+payslips |
| 2026-12-06 | Auth lokal: password/PIN disimpan sebagai SHA-256(salt:password) + salt acak (base64Url) | FR-AUTH-01, tanpa plaintext | Login update `lastLoginAt`; session disimpan di memory (`NotifierProvider`) |
| 2026-12-06 | PermissionGuard (matriks PRD §7) diterapkan di router (redirect admin-only) dan use case sensitif (generate/approve/pay, kelola pengguna) | Keamanan bukan hanya sembunyi tombol | Guard UI juga diterapkan pada aksi payroll; role actor diambil dari session |
| | Mode pajak default (none/ter/manual)? | Default seed `none` karena tabel TER masih kosong | Aktifkan `ter` hanya setelah data TER diimpor/diverifikasi |
| | Pembulatan & aturan potongan alpa final | | |

## Perubahan Dokumen
| Tanggal | Dokumen | Perubahan | Alasan |
|---------|---------|-----------|--------|

## Isu Terbuka (TODO bernomor)
| No | Deskripsi | Fase terkait | Prioritas | Status |
|----|-----------|--------------|-----------|--------|
| 1 | Cap upah BPJS KESEHATAN & JP di seed masih `0` (placeholder `TODO(verify-regulation)`) | 1 / 7 | Tinggi | Terbuka |
| 2 | Tabel `tax_bracket_ter` sengaja kosong; mode pajak default `none` sampai data TER resmi diimpor | 1 / 7 | Tinggi | Terbuka |
| 3 | Nominal PTKP di seed perlu diverifikasi terhadap regulasi terbaru sebelum pemakaian nyata | 1 / 7 | Sedang | Terbuka |
| 4 | Unggah logo perusahaan belum tersedia di form profil (field `logo_path` sudah ada) | 2 / 9 | Sedang | Terbuka |
| 5 | Import karyawan dari Excel/CSV (FR-EMP-06) belum dibuat karena di luar scope Fase 3 | 3 / 4 | Sedang | Terbuka |
| 6 | Penetapan komponen massal per departemen/jabatan (FR-COMP-05) belum dibuat | 4 | Rendah | Terbuka |

## Bug Diketahui
| No | Deskripsi | Langkah reproduksi | Status |
|----|-----------|--------------------|--------|

## Checklist Uji Manual per Fase

```text
Fase 0
[x] Alur utama berjalan (5 tab dapat dipindah; diverifikasi widget test)
[x] Input kosong / tidak valid ditolak dengan pesan jelas (N/A — belum ada form)
[x] State loading, error, dan empty tampil benar (komponen tersedia; layar masih placeholder)
[x] Data besar (10.000 dummy) tetap lancar (N/A — belum ada data)
[ ] Tidak ada crash saat rotasi / kembali / hot restart (belum diuji di perangkat)
[x] flutter analyze = 0 issue
[x] flutter test = hijau (13 test)
```

```text
Fase 1
[x] Semua tabel, enum, unique constraint, index, dan FK sesuai dokumen 03
[x] Foreign keys aktif (PRAGMA foreign_keys = 1) dan RESTRICT teruji
[x] Seed BPJS (5), PTKP (8), AppSetting (6) terisi
[x] Unique constraint teruji (departemen & karyawan)
[x] CASCADE payslip_items teruji
[x] build_runner sukses
[x] Tidak ada kolom uang bertipe real/double
[x] flutter analyze = 0 issue
[x] flutter test = hijau (20 test)
```

```text
Fase 2
[x] Profil perusahaan dapat dimuat dan disimpan dari Pengaturan
[x] CRUD departemen dan jabatan berjalan (tambah/ubah/nonaktifkan)
[x] Kode departemen unik ditolak dengan pesan jelas
[x] Departemen yang masih punya jabatan tidak bisa dihapus (repository)
[x] Nonaktifkan mempertahankan relasi jabatan
[ ] Unggah logo perusahaan (ditunda; lihat Isu Terbuka No. 4)
[x] Semua daftar memakai PagedListView dengan halaman 50
[x] State loading, error, dan empty tampil pada daftar & profil
[x] flutter analyze = 0 issue
[x] flutter test = hijau (26 test)
```

```text
Fase 3
[x] CRUD karyawan lengkap: NIK, nama, kontak, departemen, jabatan, status kerja, tanggal masuk/keluar
[x] Data keuangan: gaji pokok, bank, rekening, NPWP, PTKP, BPJS
[x] Pencarian prefix nama/NIK, filter departemen/status, pagination 50
[x] Form memakai MoneyField dan validasi field wajib, email, gaji positif, jabatan sesuai departemen
[x] Gaji pokok berubah -> SalaryHistory ditulis dalam satu transaksi
[x] Nonaktifkan karyawan (soft delete) dan aktifkan kembali
[x] Seeder 10.000 karyawan dummy hanya mode debug
[x] Test repository: pagination, search, filter, unique NIK, soft delete, riwayat gaji, rollback, seed
[x] Semua daftar memakai PagedListView
[x] flutter analyze = 0 issue
[x] flutter test = hijau (35 test)
```

```text
Fase 4
[x] Master komponen gaji CRUD (tunjangan/potongan, nominal tetap/persen gaji pokok)
[x] Flag kena pajak, dasar BPJS, tetap/tidak tetap, aktif/nonaktif
[x] Penetapan komponen per karyawan dengan override nominal/persen
[x] Rentang tanggal assignment tidak boleh tumpang tindih untuk komponen yang sama
[x] ResolveEmployeeComponents(employeeId, period) mengembalikan komponen aktif + nilai rupiah
[x] Tab Komponen pada detail karyawan menampilkan nilai resolve periode berjalan
[x] Semua daftar memakai PagedListView
[x] flutter analyze = 0 issue
[x] flutter test = hijau (49 test)
```

```text
Fase 5
[x] AttendanceSummary: simpan/muat rekap bulanan per karyawan
[x] OvertimeEntry: tambah/hapus lembur per tanggal
[x] Validasi absensi: nilai tidak negatif, total hari <= hari dalam bulan
[x] Validasi lembur: menit > 0
[x] Unique (employee, year, month) untuk rekap absensi
[x] PeriodGuard menolak ubah/hapus saat periode payroll approved/paid
[x] UI minimal: halaman Absensi & Lembur dari detail karyawan
[x] flutter analyze = 0 issue
[x] flutter test = hijau (63 test)
```

```text
Fase 6
[x] Form kasbon: karyawan, jumlah pokok, cicilan/bulan, tenor, tanggal mulai, catatan
[x] Daftar kasbon + detail dengan jadwal cicilan
[x] LoanScheduler (Dart murni) menghitung cicilan per bulan
[x] Cicilan terakhir = sisa saldo bila < installmentAmount; tidak pernah negatif
[x] Validasi input kasbon (pokok/cicilan/tenor > 0, cicilan <= pokok)
[x] Unit test LoanScheduler >= 6 kasus (termasuk cicilan terakhir kecil & pelunasan lebih awal)
[x] flutter analyze = 0 issue
[x] flutter test = hijau (70 test)
```

```text
Fase 7
[x] PayrollEngine + OvertimeCalculator + ProrataCalculator + BpjsCalculator + TaxCalculator (Dart murni)
[x] Rumus A.4: prorata, tunjangan, lembur, potongan alpa, bruto, BPJS (cap), PPh21 (none/ter/manual), kasbon
[x] Pembulatan uang via Money.percentBp / half-up rupiah per komponen
[x] Gaji bersih negatif dicegah: cicilan kasbon dibatasi, hasWarning=true
[x] Tabel kasus uji min 15 di test/unit/payroll_engine_test.dart (16 kasus engine + 3 kalkulator)
[x] Idempotensi: hitung 2x hasil sama
[x] Tanpa perubahan UI/database
[x] flutter analyze = 0 issue
[x] flutter test = hijau (89 test)
```

```text
Fase 8
[x] PayrollRepository + DriftPayrollRepository (periode, slip, detail, replace transaksi)
[x] GeneratePayrollUseCase: ambil karyawan aktif chunk 200, kumpulkan input, hitung via PayrollEngine (Isolate.run), simpan transaksi
[x] Generate idempoten: hapus slip/item/cicilan lama periode lalu tulis ulang
[x] Progress callback + Stream (executeAsStream)
[x] ApprovePayrollUseCase / MarkPayrollPaidUseCase: transisi status valid, audit log
[x] PeriodGuard/cek status menolak generate pada approved/paid
[x] Cicilan kasbon dibuat saat CALCULATED; dikunci (paidAt) saat APPROVED
[x] Test use case: transisi valid/invalid, idempotensi, rollback saat error tengah, penolakan edit approved/paid
[x] flutter analyze = 0 issue
[x] flutter test = hijau (95 test)
```

```text
Fase 9
[x] PayslipPdfService: layout slip (logo/data perusahaan, identitas karyawan, tabel pendapatan & potongan, gaji bersih, footer)
[x] Preview/cetak (printing) + bagikan (share_plus) lewat PayslipPreviewPage
[x] ExportService: rekap periode .xlsx + CSV bank generik (kode, nama, bank, no rekening, nama rekening, nominal)
[x] Generate PDF massal per slip di isolate (Isolate.run) dengan callback progress
[x] UI minimal payroll: daftar periode, generate/approve/bayar, ekspor XLSX/CSV/PDF massal, detail periode + buka slip
[x] Test unit: ExportService jumlah baris CSV sesuai, total sama dengan periode, XLSX valid
[x] flutter analyze = 0 issue
[x] flutter test = hijau (98 test)
```

```text
Fase 10
[x] DashboardRepository (Drift): count karyawan aktif, total net periode terbaru, tren 6 periode (SUM/GROUP BY)
[x] DashboardPage (S-02): kartu statistik + tren 6 bulan
[x] ReportRepository (Drift): laporan per departemen, BPJS+PPh21 per periode, biaya perusahaan (SUM/GROUP BY)
[x] ReportPage (S-14): pilih jenis/rentang, tabel, ekspor Excel
[x] ReportExportService: ekspor laporan ke .xlsx
[x] Test repository laporan dengan seed data sedang (total diketahui)
[x] flutter analyze = 0 issue
[x] flutter test = hijau (101 test)
```

```text
Fase 11
[x] PasswordHasher (salt + SHA-256) + verify
[x] PermissionGuard sesuai matriks PRD §7
[x] AuthRepository/DriftAuthRepository + AuditRepository/DriftAuditRepository
[x] Use case: setup admin pertama, login, create/reset/set-active/list user (guard admin)
[x] Guard use case sensitif: generate/approve/pay butuh actorRole + PermissionGuard
[x] Guard router go_router: redirect ke /setup jika belum ada admin, ke /login jika belum login, admin-only untuk /settings/users & /settings/audit-logs
[x] Layar: setup admin awal, login, manajemen pengguna, audit log
[x] UI payroll memakai session (actorUserId/actorRole), settings menampilkan session + logout
[x] Test: permission guard matrix per role, password hasher, auth use case (setup/login/forbidden), payroll use case updated actorRole
[x] flutter analyze = 0 issue
[x] flutter test = hijau (115 test)
```

## Catatan Performa
| Tanggal | Skenario | Hasil | Target |
|---------|----------|-------|--------|
| 2026-12-05 | Seed 10.000 karyawan dummy + query halaman pertama (in-memory, mesin dev) | ±358 ms total seed + query | < 300 ms untuk query halaman pertama |
| | Generate payroll 10.000 karyawan | | < 60 dtk |
