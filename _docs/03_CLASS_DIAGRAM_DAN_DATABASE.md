# 03 — Class Diagram, Relasi, & Skema Database

Dokumen ini adalah **sumber kebenaran model data**. Tabel Drift, entity domain, dan repository harus mengikuti dokumen ini.

## 1. Aturan Pemodelan (WAJIB)

1. **Uang = `int` (rupiah penuh)**. Tidak pernah `double`. Persentase disimpan sebagai **basis poin** (`int`, 1% = 100 bp; 0,24% = 24 bp).
2. **Primary key = `int` autoincrement** (cepat untuk data besar). Tambah kolom `uuid` hanya jika nanti butuh sync (V2).
3. **Soft delete** lewat `is_active` / `deleted_at` untuk data master; data transaksi (slip) tidak dihapus.
4. **Snapshot**: slip menyimpan salinan nilai saat dihitung (nama komponen, tarif, gaji pokok).
5. Semua tabel punya `created_at`, `updated_at` (epoch milidetik UTC, `int`).
6. Tanggal disimpan sebagai `int` epoch atau `text` ISO `yyyy-MM-dd` (pilih satu, konsisten: **gunakan DateTime Drift bawaan**).
7. **Foreign key aktif** (`PRAGMA foreign_keys = ON`) dan `ON DELETE RESTRICT` untuk data transaksi.

## 2. Enum

```text
UserRole            : admin, hr, finance, viewer
EmploymentStatus    : permanent, contract, probation, daily
Gender              : male, female
PtkpStatus          : TK0, TK1, TK2, TK3, K0, K1, K2, K3
ComponentType       : earning, deduction
ComponentCalcType   : fixed, percentOfBase
PeriodStatus        : draft, calculated, approved, paid
LoanStatus          : active, paid_off, cancelled
AdjustmentType      : earning, deduction
PayslipItemKind     : basic, allowance, overtime, bonus, absence_deduction,
                      bpjs_employee, bpjs_employer, tax, loan, other_deduction, adjustment
TaxMode             : none, ter, manual
AuditAction         : create, update, delete, approve, pay, unapprove, login, backup, restore
```

## 3. Class Diagram (relasi lengkap)

```mermaid
classDiagram
    direction LR

    class Company {
        +int id
        +String name
        +String address
        +String npwp
        +String phone
        +String logoPath
    }

    class AppUser {
        +int id
        +String username
        +String passwordHash
        +String salt
        +String fullName
        +UserRole role
        +bool isActive
        +DateTime lastLoginAt
    }

    class Department {
        +int id
        +String code
        +String name
        +bool isActive
    }

    class Position {
        +int id
        +String name
        +int departmentId
        +bool isActive
    }

    class Employee {
        +int id
        +String employeeCode
        +String fullName
        +Gender gender
        +String phone
        +String email
        +String address
        +int departmentId
        +int positionId
        +EmploymentStatus status
        +DateTime joinDate
        +DateTime resignDate
        +int baseSalary
        +String bankName
        +String bankAccountNo
        +String bankAccountName
        +String npwp
        +PtkpStatus ptkpStatus
        +bool bpjsKesehatan
        +bool bpjsKetenagakerjaan
        +bool isActive
    }

    class SalaryHistory {
        +int id
        +int employeeId
        +int oldSalary
        +int newSalary
        +DateTime effectiveDate
        +String reason
    }

    class SalaryComponent {
        +int id
        +String code
        +String name
        +ComponentType type
        +ComponentCalcType calcType
        +int defaultAmount
        +int defaultPercentBp
        +bool isTaxable
        +bool isBpjsBase
        +bool isFixed
        +bool isActive
    }

    class EmployeeComponent {
        +int id
        +int employeeId
        +int componentId
        +int overrideAmount
        +int overridePercentBp
        +DateTime startDate
        +DateTime endDate
        +bool isActive
    }

    class AttendanceSummary {
        +int id
        +int employeeId
        +int year
        +int month
        +int presentDays
        +int sickDays
        +int permitDays
        +int leaveDays
        +int absentDays
        +int lateCount
    }

    class OvertimeEntry {
        +int id
        +int employeeId
        +DateTime workDate
        +int minutes
        +int multiplierBp
        +String note
    }

    class Loan {
        +int id
        +int employeeId
        +int principal
        +int installmentAmount
        +int tenorMonths
        +DateTime startDate
        +int remainingBalance
        +LoanStatus status
        +String note
    }

    class LoanInstallment {
        +int id
        +int loanId
        +int periodId
        +int amount
        +DateTime paidAt
    }

    class PayrollPeriod {
        +int id
        +int year
        +int month
        +DateTime startDate
        +DateTime endDate
        +int workDays
        +PeriodStatus status
        +int totalGross
        +int totalNet
        +int employeeCount
        +int approvedBy
        +DateTime approvedAt
        +DateTime paidAt
    }

    class Payslip {
        +int id
        +int periodId
        +int employeeId
        +int baseSalarySnapshot
        +int grossIncome
        +int totalEarnings
        +int totalDeductions
        +int bpjsEmployee
        +int bpjsEmployer
        +int taxAmount
        +int netPay
        +String employeeNameSnapshot
        +String employeeCodeSnapshot
        +String departmentSnapshot
        +String positionSnapshot
        +PtkpStatus ptkpSnapshot
        +bool hasWarning
    }

    class PayslipItem {
        +int id
        +int payslipId
        +PayslipItemKind kind
        +String label
        +int amount
        +int sortOrder
        +int componentId
    }

    class PayrollAdjustment {
        +int id
        +int periodId
        +int employeeId
        +AdjustmentType type
        +String label
        +int amount
        +String reason
        +int createdBy
    }

    class TaxBracketTer {
        +int id
        +String category
        +int minIncome
        +int maxIncome
        +int rateBp
    }

    class PtkpRate {
        +int id
        +PtkpStatus status
        +int annualAmount
        +String terCategory
    }

    class AppSetting {
        +String key
        +String value
        +String description
    }

    class BpjsConfig {
        +int id
        +String code
        +int employeeRateBp
        +int employerRateBp
        +int salaryCap
        +DateTime effectiveFrom
    }

    class AuditLog {
        +int id
        +int userId
        +AuditAction action
        +String entityType
        +int entityId
        +String detail
        +DateTime createdAt
    }

    Company "1" --> "0..*" Department : memiliki
    Department "1" --> "0..*" Position : memiliki
    Department "1" --> "0..*" Employee : menaungi
    Position "1" --> "0..*" Employee : dijabat
    Employee "1" --> "0..*" SalaryHistory : riwayat gaji
    Employee "1" --> "0..*" EmployeeComponent : ditetapkan
    SalaryComponent "1" --> "0..*" EmployeeComponent : dipakai
    Employee "1" --> "0..*" AttendanceSummary : rekap bulanan
    Employee "1" --> "0..*" OvertimeEntry : lembur
    Employee "1" --> "0..*" Loan : kasbon
    Loan "1" --> "0..*" LoanInstallment : cicilan
    PayrollPeriod "1" --> "0..*" LoanInstallment : dipotong di
    PayrollPeriod "1" --> "0..*" Payslip : berisi
    Employee "1" --> "0..*" Payslip : menerima
    Payslip "1" *-- "1..*" PayslipItem : rincian
    SalaryComponent "0..1" --> "0..*" PayslipItem : sumber
    PayrollPeriod "1" --> "0..*" PayrollAdjustment : penyesuaian
    Employee "1" --> "0..*" PayrollAdjustment : target
    PtkpRate "1" --> "0..*" TaxBracketTer : kategori TER
    AppUser "1" --> "0..*" AuditLog : melakukan
    AppUser "1" --> "0..*" PayrollPeriod : approve
```

## 4. Class Layer Domain & Layanan (non-tabel)

```mermaid
classDiagram
    direction TB

    class PayrollEngine {
        +calculate(PayrollInput) PayrollResult
    }
    class TaxCalculator {
        <<interface>>
        +calculate(TaxInput) int
    }
    class NoTaxCalculator
    class TerTaxCalculator
    class ManualTaxCalculator
    class BpjsCalculator {
        +calculate(BpjsInput) BpjsResult
    }
    class OvertimeCalculator {
        +calculate(OvertimeInput) int
    }
    class ProrataCalculator {
        +factor(joinDate, resignDate, period) Fraction
    }
    class GeneratePayrollUseCase {
        +call(periodId) Stream~Progress~
    }
    class ApprovePeriodUseCase
    class PeriodGuard {
        +ensureEditable(PayrollPeriod)
    }
    class PayslipPdfService {
        +build(Payslip) Uint8List
    }
    class ExportService {
        +toExcel(period) File
        +toBankCsv(period) File
    }
    class Result~T~ {
        <<sealed>>
    }

    TaxCalculator <|.. NoTaxCalculator
    TaxCalculator <|.. TerTaxCalculator
    TaxCalculator <|.. ManualTaxCalculator
    PayrollEngine --> TaxCalculator
    PayrollEngine --> BpjsCalculator
    PayrollEngine --> OvertimeCalculator
    PayrollEngine --> ProrataCalculator
    GeneratePayrollUseCase --> PayrollEngine
    GeneratePayrollUseCase --> PeriodGuard
    ApprovePeriodUseCase --> PeriodGuard
```

**Catatan:** `PayrollEngine` dan semua `*Calculator` adalah **Dart murni** (tanpa import Flutter/Drift). Input & output berupa objek immutable. Inilah yang diuji unit-test.

## 5. Ringkasan Relasi & Kardinalitas

| Relasi | Tipe | ON DELETE |
|--------|------|-----------|
| Department 1—* Position | agregasi | RESTRICT |
| Department 1—* Employee | asosiasi | RESTRICT |
| Position 1—* Employee | asosiasi | RESTRICT |
| Employee 1—* SalaryHistory | komposisi | RESTRICT |
| Employee 1—* EmployeeComponent *—1 SalaryComponent | many-to-many via tabel penghubung | RESTRICT |
| Employee 1—* AttendanceSummary | asosiasi | RESTRICT |
| Employee 1—* OvertimeEntry | asosiasi | RESTRICT |
| Employee 1—* Loan 1—* LoanInstallment | asosiasi / komposisi | RESTRICT |
| PayrollPeriod 1—* Payslip | komposisi | RESTRICT |
| Payslip 1—* PayslipItem | komposisi | CASCADE (hanya saat hitung ulang DRAFT/CALCULATED) |
| PayrollPeriod 1—* PayrollAdjustment | asosiasi | RESTRICT |
| LoanInstallment *—1 PayrollPeriod | asosiasi | RESTRICT |

## 6. Constraint & Indeks (kunci performa data besar)

### Unique constraint
| Tabel | Kolom |
|-------|-------|
| `employees` | `employee_code` |
| `departments` | `code` |
| `app_users` | `username` |
| `salary_components` | `code` |
| `payroll_periods` | `(year, month)` |
| `payslips` | `(period_id, employee_id)` |
| `attendance_summaries` | `(employee_id, year, month)` |
| `employee_components` | `(employee_id, component_id, start_date)` |
| `loan_installments` | `(loan_id, period_id)` |

### Indeks (non-unique)
| Tabel | Kolom | Tujuan |
|-------|-------|--------|
| `employees` | `full_name` | pencarian nama |
| `employees` | `(department_id, is_active)` | filter |
| `employees` | `(is_active, join_date)` | seleksi karyawan aktif |
| `payslips` | `period_id` | daftar slip per periode |
| `payslips` | `employee_id` | riwayat slip karyawan |
| `payslip_items` | `payslip_id` | muat rincian cepat |
| `overtime_entries` | `(employee_id, work_date)` | rekap lembur per bulan |
| `loans` | `(employee_id, status)` | kasbon aktif |
| `audit_logs` | `(created_at)` dan `(entity_type, entity_id)` | filter log |

### Pagination
- Daftar besar memakai **`LIMIT 50 OFFSET n`** (sederhana) atau **keyset** (`WHERE id > lastId ORDER BY id LIMIT 50`) untuk tabel > 100rb baris (`payslips`, `audit_logs`). Gunakan keyset untuk tabel tersebut.
- Pencarian teks: `LIKE 'kata%'` (memakai indeks) — hindari `%kata%` pada tabel besar; gunakan FTS5 bila perlu di V1.1.

## 7. Estimasi Skala

| Entitas | Estimasi 3 tahun (10k karyawan) | Catatan |
|---------|--------------------------------|---------|
| employees | 10.000 | ringan |
| payslips | 360.000 | perlu indeks & keyset |
| payslip_items | ~4.000.000 | jangan dimuat sekaligus, hanya per slip |
| audit_logs | 1.000.000+ | rotasi/arsip di V1.1 |

SQLite sanggup menangani skala ini dengan indeks yang benar. Risiko terbesar bukan DB, melainkan **memuat semua baris ke memori** dan **menghitung di main isolate** — dilarang di aturan coding.

## 8. Seed Data Awal (default, dapat diedit di UI)

> **Penting:** nilai di bawah hanya titik awal. Regulasi dan batas upah berubah berkala. **Verifikasi dengan sumber resmi/konsultan sebelum pemakaian nyata.**

**BPJS (basis poin; 100 bp = 1%)**

| Kode | Karyawan | Perusahaan | Cap upah |
|------|---------:|-----------:|----------|
| KESEHATAN | 100 | 400 | sesuai ketentuan terbaru |
| JHT | 200 | 370 | tanpa cap |
| JP | 100 | 200 | sesuai ketentuan terbaru |
| JKK | 0 | 24–174 (sesuai kelas risiko) | tanpa cap |
| JKM | 0 | 30 | tanpa cap |

**PTKP**: tabel `ptkp_rates` diisi sesuai ketentuan berlaku (TK0…K3 + kategori TER A/B/C).
**TER**: tabel `tax_bracket_ter` diisi/impor dari lampiran peraturan terbaru. Jika kosong, aplikasi memaksa mode `none` atau `manual` dan menampilkan peringatan.

## 9. Mapping ke Kode (ringkas)

| Konsep | Lokasi |
|--------|--------|
| Tabel Drift | `lib/core/database/tables/*.dart` |
| Entity domain (immutable) | `lib/features/<fitur>/domain/entities/` |
| Mapper tabel ↔ entity | `lib/features/<fitur>/data/mappers/` |
| Repository (abstract) | `lib/features/<fitur>/domain/repositories/` |
| Repository (Drift impl) | `lib/features/<fitur>/data/repositories/` |
| Mesin hitung | `lib/features/payroll/domain/engine/` |
