# 04 — Arsitektur & Aturan Coding

Dokumen ini **dilampirkan/dirujuk di setiap prompt**. Tujuannya: kode konsisten, mudah diuji, dan minim bug.

## 1. Tech Stack

| Kebutuhan | Pilihan | Alasan |
|-----------|---------|--------|
| Framework | Flutter (stable terbaru), Dart 3, null-safety | |
| State management | **flutter_riverpod** | Sederhana, teruji, mudah dites, cocok untuk AI coding |
| Database | **drift** (+ `sqlite3_flutter_libs`) | Type-safe, migrasi jelas, query kuat, stream reaktif |
| Navigasi | **go_router** | Deklaratif, mendukung guard role |
| Format | `intl` | Rupiah & tanggal Indonesia |
| PDF | `pdf` + `printing` | Slip gaji |
| Excel/CSV | `excel`, `csv` | Ekspor/impor |
| File & share | `file_picker`, `share_plus`, `path_provider` | |
| Hash password | `crypto` / `cryptography` (salt + hash) | |
| Test | `flutter_test`, `mocktail` | |
| Lint | `flutter_lints` + aturan tambahan | |

> **Instal paket dengan `flutter pub add <nama>`** agar versi terbaru yang kompatibel terpilih. Jangan menulis nomor versi dari ingatan.

**Alternatif & trade-off:**
- Bloc: lebih ketat, tapi lebih banyak boilerplate → lebih lambat untuk vibe coding.
- Isar/Hive: mudah, tapi query relasional (join, agregasi laporan) lemah → tidak cocok untuk payroll.
- Backend (Supabase/Firebase): perlu bila multi-user/perangkat; ditunda ke V2 melalui abstraksi repository.

## 2. Arsitektur: Feature-First + Clean (versi ringan)

```
presentation (Widget, Controller/Notifier)
        ↓ memanggil
domain (Entity, UseCase, Repository abstract, Engine)  ← Dart murni
        ↑ diimplementasi
data (Drift DAO, Repository impl, Mapper)
```

**Aturan arah dependensi:** `presentation → domain ← data`. `domain` **tidak boleh** meng-import Flutter, Drift, atau package UI.

### Struktur folder

```
lib/
  main.dart
  app/
    app.dart                 # MaterialApp.router
    router.dart              # go_router + guard role
    theme/                   # app_theme.dart, colors.dart, text_styles.dart
  core/
    database/
      app_database.dart
      tables/                # satu file per tabel
      daos/
      migrations/
    errors/                  # app_exception.dart, result.dart
    utils/                   # money.dart, date_utils.dart, validators.dart, logger.dart
    constants/               # app_constants.dart, enums.dart
    widgets/                 # komponen reusable (lihat PRD §6)
    providers/               # provider global (database, session)
  features/
    auth/{data,domain,presentation}
    company/...
    employee/...
    component/...            # komponen gaji
    attendance/...
    loan/...
    payroll/
      domain/engine/         # payroll_engine.dart, tax/, bpjs/, overtime/, prorata/
      domain/usecases/
      data/
      presentation/
    payslip/...              # pdf, share
    report/...
    dashboard/...
    settings/...
test/
  unit/                      # engine, validators, money
  repository/                # DB in-memory
  widget/                    # layar penting
docs/                        # paket dokumen ini
```

**Batas ukuran:** 1 file ≤ ~300 baris, 1 widget publik per file, 1 fungsi ≤ ~40 baris. Jika melebihi, pecah.

## 3. Aturan Coding (WAJIB)

### 3.1 Uang & angka
1. Uang = `int` rupiah. **Dilarang `double`** untuk uang.
2. Persentase = basis poin `int`. Rumus: `amount = (base * bp + 5000) ~/ 10000` (pembulatan half-up).
3. Semua konversi tampilan lewat `Money.format(int)` → `Rp 1.500.000`. Tidak ada `NumberFormat` tersebar di widget.
4. Tidak ada angka ajaib (magic number); tarif/cap dari konfigurasi DB.

### 3.2 Penanganan error
1. Repository & use case mengembalikan **`Result<T>`** (`Success`/`Failure(AppException)`), tidak melempar exception mentah ke UI.
2. UI menangani 3 state di setiap layar data: **loading, error, empty** (pakai `AsyncValue.when`).
3. Pesan error untuk pengguna dalam Bahasa Indonesia, singkat, ada langkah lanjut.
4. Jangan `catch (e) {}` kosong. Minimal log lewat `Logger`.

### 3.3 State & UI
1. Widget **tidak berisi logika bisnis** dan **tidak memanggil DB langsung**.
2. Logika UI di `Notifier`/`AsyncNotifier`; logika bisnis di use case/engine.
3. `setState` hanya untuk state lokal sepele (mis. toggle visibilitas password).
4. Gunakan `const` constructor sebisa mungkin; `ListView.builder` untuk semua daftar.
5. Tidak ada warna/ukuran hardcode di widget — pakai `Theme.of(context)` & token di `app/theme`.
6. Semua teks UI di satu tempat konstan jika dipakai >1 kali (siapkan untuk lokalisasi).

### 3.4 Database & performa
1. **Semua daftar pakai pagination** (default 50). Dilarang `select().get()` tanpa limit pada tabel transaksi.
2. Operasi tulis banyak (generate payroll, import) memakai **`transaction`** dan **batch insert**.
3. Generate payroll berjalan **di luar UI thread** (isolate/`compute`) dengan progress per chunk (mis. 200 karyawan).
4. Hindari query N+1: ambil data terkait dengan join/`IN (...)` per chunk.
5. Setiap migrasi skema menaikkan `schemaVersion` dan punya langkah `onUpgrade` + test.

### 3.5 Keamanan & integritas
1. Password/PIN: salt unik + hash; tidak pernah disimpan atau di-log mentah.
2. Cek hak akses & status periode di **use case** (`PeriodGuard`, `PermissionGuard`), bukan hanya UI.
3. Data pribadi (rekening, NPWP) tidak masuk log/crash report.
4. Input divalidasi di dua lapis: form (UX) dan use case (kebenaran).

### 3.6 Penamaan & gaya
| Hal | Aturan |
|-----|--------|
| File | `snake_case.dart` |
| Kelas | `PascalCase` |
| Variabel/fungsi | `camelCase` |
| Provider | akhiran `Provider` (`employeeListProvider`) |
| Tabel Drift | `PascalCase` kelas jamak (`Employees`), kolom `camelCase` |
| Use case | kata kerja (`GeneratePayroll`, `ApprovePeriod`) |
| Bahasa kode | Inggris untuk identifier; Indonesia untuk teks UI & dokumentasi |
| Komentar | Jelaskan **mengapa**, bukan **apa**; wajib pada rumus gaji dan aturan bisnis (`// BR-05`) |

### 3.7 Lint (`analysis_options.yaml` minimal)
Aktifkan: `flutter_lints`, `prefer_const_constructors`, `prefer_final_locals`, `avoid_print`, `unawaited_futures`, `always_declare_return_types`, `require_trailing_commas`, `avoid_dynamic_calls`, `cancel_subscriptions`.

## 4. Strategi Testing

| Lapis | Apa yang diuji | Wajib? |
|-------|----------------|--------|
| Unit — engine | `PayrollEngine`, `BpjsCalculator`, `TaxCalculator`, `ProrataCalculator`, `OvertimeCalculator` | **Wajib, cakupan ≥ 90%** |
| Unit — util | `Money`, validator, date util | Wajib |
| Repository | Drift in-memory: CRUD, unique, FK, pagination, migrasi | Wajib per fase data |
| Use case | `PeriodGuard`, status transisi, kasbon | Wajib |
| Widget | Form karyawan, daftar, layar slip | Dianjurkan |
| Golden/integrasi | Alur generate→approve→bayar | V1.1 |

**Aturan test mesin hitung:**
- Tulis test **sebelum/bersama** implementasi (tabel kasus uji di dokumen fase).
- Setiap kasus uji memuat input, hasil yang diharapkan (dihitung manual/Excel), dan komentar rumus.
- Kasus wajib: lihat `01_WORKFLOW_ANALISIS.md` §A.6.

## 5. Pola Kode Contoh

### Result
```dart
sealed class Result<T> {
  const Result();
}
final class Success<T> extends Result<T> {
  const Success(this.value);
  final T value;
}
final class Failure<T> extends Result<T> {
  const Failure(this.error);
  final AppException error;
}
```

### Money
```dart
abstract final class Money {
  /// Persen (basis poin) dari nilai dasar, dibulatkan half-up.
  static int percentBp(int base, int bp) => (base * bp + 5000) ~/ 10000;
  static String format(int rupiah) { /* intl id_ID, "Rp 1.500.000" */ }
}
```

### Repository (abstract di domain)
```dart
abstract interface class EmployeeRepository {
  Future<Result<List<Employee>>> getPage({
    required int limit,
    required int offset,
    String? query,
    int? departmentId,
    bool? isActive,
  });
  Future<Result<Employee>> getById(int id);
  Future<Result<int>> create(Employee e);
  Future<Result<void>> update(Employee e);
  Future<Result<void>> deactivate(int id);
}
```

### Guard periode
```dart
final class PeriodGuard {
  Result<void> ensureEditable(PayrollPeriod p) =>
      (p.status == PeriodStatus.approved || p.status == PeriodStatus.paid)
          ? const Failure(AppException.locked('Periode sudah dikunci.'))
          : const Success(null);
}
```

## 6. Konvensi Git

- Branch: `main` (stabil) + `feat/fase-<n>-<nama>`.
- Commit kecil, pesan: `feat(employee): tambah pagination daftar karyawan`.
- Satu **tag** per fase selesai: `fase-3-selesai`.
- Jangan commit file hasil generate yang besar tanpa perlu; **commit `*.g.dart` Drift** agar build konsisten (atau jalankan build_runner di CI — pilih satu dan catat di tracker).

## 7. Definition of Done (per fase)

- [ ] Semua item scope fase selesai, tidak ada fitur di luar scope.
- [ ] `flutter analyze` → **0 issue**.
- [ ] `flutter test` → hijau, termasuk test baru.
- [ ] Layar punya state loading/error/empty.
- [ ] Tidak ada `TODO` tanpa nomor isu di tracker.
- [ ] Checklist uji manual fase terisi.
- [ ] `07_PROGRESS_TRACKER.md` diperbarui, commit & tag dibuat.
