# 02 — Product Requirement Document (PRD)

**Nama produk (kerja):** GajiKu Payroll
**Platform:** Flutter (Android utama; desktop/web opsional V2)
**Versi dokumen:** 1.0

---

## 1. Ringkasan

Aplikasi penggajian karyawan yang **sederhana, modern, dan cepat**, memungkinkan bagian HR/Finance mengelola data karyawan, komponen gaji, absensi rekap, lembur, kasbon, menghitung gaji bulanan otomatis, membuat slip gaji PDF, dan mengekspor laporan. Dirancang untuk **ribuan hingga puluhan ribu karyawan** dengan data historis bertahun-tahun.

## 2. Tujuan & Non-Tujuan

### Tujuan
- G1: Menghitung gaji semua karyawan dalam satu periode secara akurat dan dapat diaudit.
- G2: UI sederhana — tugas utama (generate gaji, lihat slip) selesai ≤ 3 langkah.
- G3: Tetap responsif dengan ≥ 10.000 karyawan dan ≥ 500.000 slip historis.
- G4: Kode mudah dikembangkan bertahap (modular per fitur, teruji).

### Non-Tujuan (tidak dikerjakan di MVP)
- Absensi harian real-time / fingerprint / GPS.
- Integrasi API bank/e-Filing pajak langsung.
- Multi-perusahaan dalam satu instalasi (V2).
- Sinkronisasi multi-perangkat/cloud (V2).
- Aplikasi karyawan (self-service) (V2).

## 3. Persona

| Persona | Kebutuhan | Pain point |
|---------|-----------|------------|
| **Rina (HR Staff)** | Input/ubah data karyawan cepat, cari karyawan | Excel berantakan, data ganda |
| **Budi (Finance)** | Hitung gaji tepat, approve, export transfer | Salah hitung, tidak ada jejak perubahan |
| **Pak Andi (Owner/Admin)** | Lihat total biaya gaji, kontrol akses | Tidak tahu ke mana biaya gaji naik |

## 4. Modul & Kebutuhan Fungsional

Prioritas: **P0** = wajib MVP, **P1** = penting (V1.1), **P2** = nanti (V2).

### 4.1 Autentikasi & Pengguna
| ID | Kebutuhan | Prioritas |
|----|-----------|-----------|
| FR-AUTH-01 | Login dengan username + PIN/password (hash, bukan plaintext) | P0 |
| FR-AUTH-02 | Role: Admin, HR, Finance, Viewer dengan hak akses berbeda | P0 |
| FR-AUTH-03 | Kelola pengguna (tambah, nonaktifkan, reset password) oleh Admin | P0 |
| FR-AUTH-04 | Auto-lock setelah idle (opsional) | P1 |

### 4.2 Profil Perusahaan & Organisasi
| ID | Kebutuhan | Prioritas |
|----|-----------|-----------|
| FR-ORG-01 | Profil perusahaan (nama, alamat, NPWP, logo untuk slip) | P0 |
| FR-ORG-02 | CRUD Departemen | P0 |
| FR-ORG-03 | CRUD Jabatan (posisi) | P0 |

### 4.3 Karyawan
| ID | Kebutuhan | Prioritas |
|----|-----------|-----------|
| FR-EMP-01 | CRUD karyawan: NIK internal, nama, kontak, departemen, jabatan, status kerja, tanggal masuk, tanggal keluar | P0 |
| FR-EMP-02 | Data keuangan: gaji pokok, bank, no. rekening, NPWP, status PTKP, kepesertaan BPJS | P0 |
| FR-EMP-03 | Pencarian & filter (nama/NIK, departemen, status) dengan pagination | P0 |
| FR-EMP-04 | Nonaktifkan karyawan (soft delete), bukan hapus permanen | P0 |
| FR-EMP-05 | Riwayat perubahan gaji pokok | P1 |
| FR-EMP-06 | Import karyawan dari Excel/CSV dengan validasi per baris | P1 |
| FR-EMP-07 | Foto karyawan | P2 |

### 4.4 Komponen Gaji
| ID | Kebutuhan | Prioritas |
|----|-----------|-----------|
| FR-COMP-01 | Master komponen: tunjangan (EARNING) & potongan (DEDUCTION), tetap/tidak tetap | P0 |
| FR-COMP-02 | Jenis hitung: nominal tetap atau persentase dari gaji pokok | P0 |
| FR-COMP-03 | Penetapan komponen per karyawan (override nominal) | P0 |
| FR-COMP-04 | Flag kena pajak & masuk dasar BPJS | P0 |
| FR-COMP-05 | Penetapan komponen massal (per departemen/jabatan) | P1 |

### 4.5 Absensi (Rekap) & Lembur
| ID | Kebutuhan | Prioritas |
|----|-----------|-----------|
| FR-ATT-01 | Input rekap bulanan per karyawan: hadir, sakit, izin, cuti, alpa | P0 |
| FR-ATT-02 | Input lembur: tanggal, jam, (opsional) keterangan | P0 |
| FR-ATT-03 | Import rekap dari Excel | P1 |
| FR-ATT-04 | Absensi harian | P2 |

### 4.6 Kasbon / Pinjaman
| ID | Kebutuhan | Prioritas |
|----|-----------|-----------|
| FR-LOAN-01 | Catat kasbon: jumlah, tenor, cicilan/bulan, tanggal mulai | P0 |
| FR-LOAN-02 | Cicilan otomatis terpotong tiap periode sampai lunas | P0 |
| FR-LOAN-03 | Riwayat & sisa kasbon per karyawan | P0 |

### 4.7 Payroll (inti)
| ID | Kebutuhan | Prioritas |
|----|-----------|-----------|
| FR-PAY-01 | Buat periode gaji (bulan/tahun), satu periode unik per bulan | P0 |
| FR-PAY-02 | Generate payroll semua karyawan aktif (dengan progress bar) | P0 |
| FR-PAY-03 | Hitung ulang idempoten selama status DRAFT/CALCULATED | P0 |
| FR-PAY-04 | Lihat rincian slip per karyawan, termasuk item per baris | P0 |
| FR-PAY-05 | Penyesuaian manual per slip (bonus/potongan satu kali) dengan alasan | P0 |
| FR-PAY-06 | Approve, tandai dibayar, dan penguncian periode | P0 |
| FR-PAY-07 | Mode pajak: NONE / TER (tabel tarif editable) / MANUAL | P0 |
| FR-PAY-08 | Rekonsiliasi Desember (PPh21 tahunan) | P2 |
| FR-PAY-09 | THR & bonus tahunan sebagai periode khusus | P1 |

### 4.8 Slip & Ekspor
| ID | Kebutuhan | Prioritas |
|----|-----------|-----------|
| FR-OUT-01 | Slip gaji PDF per karyawan (logo perusahaan) | P0 |
| FR-OUT-02 | Slip PDF massal (per periode) | P1 |
| FR-OUT-03 | Bagikan slip via share sheet (WhatsApp/email) | P0 |
| FR-OUT-04 | Ekspor rekap gaji periode ke Excel/CSV | P0 |
| FR-OUT-05 | Ekspor file transfer bank (CSV generik) | P1 |

### 4.9 Dashboard & Laporan
| ID | Kebutuhan | Prioritas |
|----|-----------|-----------|
| FR-RPT-01 | Dashboard: jumlah karyawan aktif, total gaji bulan ini, tren 6 bulan | P0 |
| FR-RPT-02 | Laporan gaji per departemen | P1 |
| FR-RPT-03 | Laporan BPJS & PPh21 per periode | P1 |
| FR-RPT-04 | Laporan biaya perusahaan (gaji + BPJS perusahaan) | P1 |

### 4.10 Pengaturan & Sistem
| ID | Kebutuhan | Prioritas |
|----|-----------|-----------|
| FR-SET-01 | Konfigurasi BPJS (tarif & cap) dan tabel PTKP/TER yang bisa diedit | P0 |
| FR-SET-02 | Aturan hitung: hari kerja/bulan, rumus lembur, prorata, potongan alpa | P0 |
| FR-SET-03 | Audit log (siapa, kapan, apa) | P0 |
| FR-SET-04 | Backup & restore database (file) | P1 |
| FR-SET-05 | Tema terang/gelap | P1 |

## 5. Kebutuhan Non-Fungsional

| ID | Kebutuhan | Target ukur |
|----|-----------|-------------|
| NFR-01 | **Performa list** | Buka daftar 10.000 karyawan < 300 ms halaman pertama (pagination 50) |
| NFR-02 | **Performa generate** | 10.000 slip dihitung < 60 detik di perangkat menengah, UI tidak freeze (isolate + progress) |
| NFR-03 | **Akurasi** | Selisih hitung = 0 rupiah terhadap kasus uji manual |
| NFR-04 | **Keamanan** | Password hash (salted), data sensitif tidak di log, backup opsional dienkripsi |
| NFR-05 | **Integritas** | Transaksi DB atomik saat generate; gagal = rollback total |
| NFR-06 | **Maintainability** | Tidak ada file > ~300 baris; cakupan test mesin hitung ≥ 90% |
| NFR-07 | **Kualitas** | `flutter analyze` 0 issue, lint ketat |
| NFR-08 | **Lokalisasi** | Bahasa Indonesia, format `Rp 1.500.000`, tanggal `dd MMM yyyy` |
| NFR-09 | **Aksesibilitas** | Kontras cukup, target sentuh ≥ 48dp, dukung font scaling |

## 6. Desain UI/UX (ringkas, modern, simple)

**Prinsip:** Material 3, satu warna aksen, kartu bersih, banyak ruang putih, tipografi jelas, aksi utama selalu terlihat (FAB / tombol primer).

**Navigasi:** `NavigationBar` bawah (mobile) / `NavigationRail` (layar lebar) dengan 5 tab:

1. **Beranda** — ringkasan & aksi cepat
2. **Karyawan**
3. **Payroll**
4. **Laporan**
5. **Pengaturan**

### Daftar layar

| Kode | Layar | Catatan |
|------|-------|---------|
| S-01 | Login | username + PIN |
| S-02 | Beranda/Dashboard | kartu statistik + grafik tren |
| S-03 | Daftar Karyawan | search, filter, infinite scroll |
| S-04 | Detail Karyawan | tab: Profil, Gaji, Komponen, Kasbon, Riwayat slip |
| S-05 | Form Karyawan | validasi inline, stepper bila panjang |
| S-06 | Master Departemen & Jabatan | list + dialog form |
| S-07 | Master Komponen Gaji | list + form |
| S-08 | Rekap Absensi & Lembur | per periode, per karyawan |
| S-09 | Kasbon | list + form + jadwal cicilan |
| S-10 | Daftar Periode Payroll | status chip |
| S-11 | Detail Periode | ringkasan total, tombol Generate/Approve/Bayar |
| S-12 | Daftar Slip dalam Periode | search + pagination |
| S-13 | Detail Slip | rincian item, penyesuaian, PDF |
| S-14 | Laporan | pilih jenis, rentang, ekspor |
| S-15 | Pengaturan Umum | perusahaan, aturan hitung |
| S-16 | Konfigurasi Tarif | BPJS, PTKP, TER |
| S-17 | Manajemen Pengguna | Admin saja |
| S-18 | Audit Log | filter pengguna/tanggal |
| S-19 | Backup & Restore | |

### Komponen UI wajib (reusable, di `core/widgets`)
`AppScaffold`, `AppTextField`, `MoneyField`, `AppDropdown`, `StatusChip`, `EmptyState`, `ErrorState`, `LoadingSkeleton`, `ConfirmDialog`, `PagedListView`, `StatCard`, `SearchBarField`.

## 7. Matriks Hak Akses

| Fitur | Admin | HR | Finance | Viewer |
|-------|:-----:|:--:|:-------:|:------:|
| Kelola pengguna & pengaturan tarif | ✅ | ❌ | ❌ | ❌ |
| Kelola karyawan & komponen | ✅ | ✅ | 👁 | 👁 |
| Input absensi/lembur/kasbon | ✅ | ✅ | ✅ | ❌ |
| Generate payroll | ✅ | ❌ | ✅ | ❌ |
| Approve / Bayar | ✅ | ❌ | ✅ | ❌ |
| Batalkan approve | ✅ | ❌ | ❌ | ❌ |
| Laporan & slip | ✅ | 👁 | ✅ | 👁 |
| Audit log & backup | ✅ | ❌ | ❌ | ❌ |

(✅ penuh, 👁 hanya lihat, ❌ tidak ada akses). Hak akses **diperiksa di layer use case**, bukan hanya menyembunyikan tombol.

## 8. Kriteria Penerimaan MVP

- [ ] Semua FR bertanda P0 berjalan.
- [ ] 5 skenario gaji manual (sederhana, lembur, alpa, kasbon, prorata) cocok 100% dengan hitungan Excel.
- [ ] Data uji 10.000 karyawan: list lancar, generate selesai tanpa crash.
- [ ] Periode PAID tidak bisa diubah lewat jalur mana pun.
- [ ] `flutter analyze` 0 issue; semua test hijau.
- [ ] Backup lalu restore menghasilkan data identik.

## 9. Asumsi

- Satu perusahaan, satu perangkat/instalasi pada MVP.
- Mata uang IDR, tanpa desimal.
- Regulasi Indonesia (PPh 21, BPJS); **tarif harus diverifikasi sebelum penggunaan nyata**.

## 10. Roadmap Rilis

| Rilis | Isi |
|-------|-----|
| **MVP (v1.0)** | Semua P0 |
| **v1.1** | Semua P1 (import Excel, laporan lanjutan, backup, bulk slip) |
| **v2.0** | P2: multi-perusahaan, cloud sync, self-service karyawan, absensi harian, rekonsiliasi PPh21 Desember |
