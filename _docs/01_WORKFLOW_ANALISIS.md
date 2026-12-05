# 01 — Analisis Workflow

Dokumen ini terdiri dari dua bagian: **(A) alur bisnis penggajian** dan **(B) alur pengembangan aplikasi**.

---

## A. Alur Bisnis Penggajian

### A.1 Aktor

| Aktor | Peran |
|-------|-------|
| **Admin** | Kelola pengguna, pengaturan sistem, konfigurasi tarif, backup |
| **HR** | Kelola data karyawan, komponen gaji, absensi, lembur, kasbon |
| **Finance** | Hitung gaji, review, approve, tandai dibayar, laporan |
| **Viewer** | Hanya melihat laporan/slip (opsional) |

### A.2 Siklus Gaji Bulanan (alur utama)

```mermaid
flowchart TD
    A[Mulai periode baru] --> B[Buat Periode Gaji<br/>bulan + tahun]
    B --> C[Input rekap absensi & lembur]
    C --> D[Input kasbon / potongan khusus / bonus]
    D --> E[Generate Payroll<br/>hitung semua karyawan aktif]
    E --> F{Review hasil}
    F -- ada salah --> G[Koreksi data sumber]
    G --> E
    F -- sesuai --> H[Approve periode]
    H --> I[Generate slip gaji PDF]
    I --> J[Export file transfer bank / Excel]
    J --> K[Tandai Dibayar]
    K --> L[Periode terkunci - read only]
```

### A.3 Status Periode (state machine)

```mermaid
stateDiagram-v2
    [*] --> DRAFT
    DRAFT --> CALCULATED: Generate Payroll
    CALCULATED --> DRAFT: Reset / koreksi
    CALCULATED --> CALCULATED: Hitung ulang
    CALCULATED --> APPROVED: Approve (Finance)
    APPROVED --> PAID: Tandai Dibayar
    APPROVED --> CALCULATED: Batalkan approve (Admin + alasan)
    PAID --> [*]
```

**Aturan status:**
- `DRAFT`: data input boleh diubah, belum ada slip.
- `CALCULATED`: slip sudah dihitung, boleh dihitung ulang.
- `APPROVED`: data input & slip **terkunci**; pembatalan hanya Admin + wajib alasan (masuk audit log).
- `PAID`: final, **tidak bisa diubah sama sekali**. Koreksi dilakukan lewat penyesuaian di periode berikutnya.

### A.4 Alur Perhitungan Gaji per Karyawan

```mermaid
flowchart LR
    S[Gaji Pokok] --> G[Penghasilan Bruto]
    T[Tunjangan tetap & tidak tetap] --> G
    L[Upah lembur] --> G
    B[Bonus / THR] --> G
    G --> X[Dikurangi potongan absensi]
    X --> BP[Hitung BPJS porsi karyawan]
    X --> PJ[Hitung PPh 21]
    BP --> N[Gaji Bersih / Take Home Pay]
    PJ --> N
    K[Cicilan kasbon & potongan lain] --> N
```

**Rumus (urutan wajib):**

1. `gaji_pokok` (dari karyawan, snapshot saat generate)
2. `total_tunjangan` = Σ komponen tipe EARNING aktif milik karyawan
3. `upah_lembur` = jam lembur × tarif lembur per jam (aturan di Pengaturan)
4. `potongan_absensi` = hari alpa × (gaji_pokok ÷ hari_kerja_sebulan) *(aturan bisa diubah di Pengaturan)*
5. `bruto` = gaji_pokok + total_tunjangan + upah_lembur + bonus − potongan_absensi
6. `dasar_bpjs` = gaji_pokok + tunjangan tetap, lalu dibatasi batas atas (cap) di konfigurasi
7. `bpjs_karyawan` = JHT + JP + Kesehatan (persentase × dasar masing-masing, dengan cap)
8. `bpjs_perusahaan` = JHT + JP + Kesehatan + JKK + JKM (hanya untuk laporan biaya, tidak mengurangi gaji)
9. `pph21` = fungsi `TaxCalculator` (mode: NONE / TER / MANUAL — lihat dokumen 04 & 05)
10. `potongan_lain` = Σ komponen DEDUCTION + cicilan kasbon periode itu
11. `gaji_bersih` = bruto − bpjs_karyawan − pph21 − potongan_lain

**Aturan pembulatan:** pembulatan ke rupiah terdekat (half-up) **per baris komponen**, bukan di akhir. Semua uang `int`.

### A.5 Aturan Bisnis (Business Rules)

| ID | Aturan |
|----|--------|
| BR-01 | Satu karyawan hanya punya satu slip per periode (unique `period_id + employee_id`). |
| BR-02 | Hanya karyawan berstatus aktif pada periode itu yang ikut dihitung (cek `join_date` dan `resign_date`). |
| BR-03 | Karyawan yang masuk/keluar di tengah bulan: gaji prorata berdasarkan hari kerja (opsi di Pengaturan). |
| BR-04 | Slip menyimpan **snapshot** (nilai gaji pokok, tarif, nama komponen). Perubahan master data tidak mengubah slip lama. |
| BR-05 | Periode `APPROVED`/`PAID` tidak bisa diubah; semua upaya ditolak di layer domain, bukan hanya UI. |
| BR-06 | Kasbon: cicilan otomatis terpotong per periode sampai lunas; sisa tidak boleh negatif. |
| BR-07 | Gaji bersih tidak boleh negatif; jika negatif, tandai peringatan dan batasi potongan kasbon (jangan lewati ambang). |
| BR-08 | Data karyawan tidak dihapus permanen jika sudah punya slip; gunakan **soft delete / nonaktif**. |
| BR-09 | Semua perubahan penting (approve, ubah gaji pokok, ubah tarif) masuk **audit log**. |
| BR-10 | Tarif pajak/BPJS dibaca dari tabel konfigurasi, bukan konstanta di kode. |

### A.6 Kasus Tepi (edge case) yang HARUS diuji

- Karyawan baru masuk tanggal 20 (prorata).
- Karyawan resign di tengah bulan.
- Gaji di atas batas cap BPJS.
- Kasbon cicilan terakhir lebih kecil dari cicilan normal.
- Lembur 0 jam, alpa 0 hari, tanpa komponen sama sekali.
- Hitung ulang payroll dua kali → hasil identik (idempoten).
- Dua karyawan nama dan NIK mirip (validasi NIK unik).
- 10.000+ karyawan: generate payroll tidak membekukan UI.

---

## B. Alur Pengembangan Aplikasi (workflow coding)

```mermaid
flowchart TD
    P0[Fase 0: Setup & fondasi] --> P1[Fase 1: Database & core]
    P1 --> P2[Fase 2: Master organisasi]
    P2 --> P3[Fase 3: Karyawan]
    P3 --> P4[Fase 4: Komponen gaji]
    P4 --> P5[Fase 5: Absensi & lembur]
    P5 --> P6[Fase 6: Kasbon]
    P6 --> P7[Fase 7: Mesin hitung gaji + unit test]
    P7 --> P8[Fase 8: Periode & slip gaji]
    P8 --> P9[Fase 9: PDF, Excel, export bank]
    P9 --> P10[Fase 10: Dashboard & laporan]
    P10 --> P11[Fase 11: Auth, role, audit log]
    P11 --> P12[Fase 12: Backup, import, performa, rilis]
```

### B.1 Siklus kerja tiap fase (WAJIB)

```mermaid
flowchart LR
    R[Baca dokumen fase] --> PR[Kirim prompt fase]
    PR --> C[AI menulis kode]
    C --> AN[flutter analyze = 0 issue]
    AN --> T[flutter test lulus]
    T --> M[Uji manual checklist fase]
    M --> U[Update progress tracker]
    U --> G[git commit + tag fase]
    G --> N[Fase berikutnya]
    AN -- gagal --> FIX[Perbaiki dulu]
    T -- gagal --> FIX
    M -- gagal --> FIX
    FIX --> AN
```

### B.2 Mengapa urutan ini (alasan teknis)

| Keputusan | Alasan | Alternatif (dan kenapa tidak dipilih) |
|-----------|--------|----------------------------------------|
| Database & domain sebelum UI | Bug di model data mahal diperbaiki belakangan | UI dulu: cepat terlihat, tapi sering ditulis ulang |
| Mesin hitung terpisah sebelum layar payroll | Bisa diuji tanpa UI, deterministik | Hitung di dalam widget/provider: sulit diuji, rawan bug |
| Offline SQLite (Drift) | Cepat, murah, kuat untuk puluhan ribu baris | Firestore: biaya per baca, query agregasi terbatas |
| Fitur kecil (kasbon, absensi) sebelum payroll | Payroll bergantung pada data input | Payroll dulu: terpaksa pakai data dummy lalu refactor |
| Fase dengan checklist | Mencegah bug "menumpuk diam-diam" | Kerjakan semuanya lalu uji: debugging lintas modul sangat sulit |

### B.3 Risiko & mitigasi

| Risiko | Mitigasi |
|--------|----------|
| AI mengubah file di luar scope fase | Aturan di `06_AGENT_RULES.md`: hanya sentuh file yang disebut; wajib sebut file yang diubah |
| Regresi saat fase baru | Unit test mesin hitung + test repository dijalankan tiap fase |
| Hasil hitung salah | Test dengan kasus manual (hitung di Excel dulu, bandingkan) |
| UI lag di data banyak | Pagination, `ListView.builder`, indeks DB, hitung di isolate |
| Regulasi berubah | Tarif sebagai konfigurasi di DB |
