import 'enums.dart';

/// Label Bahasa Indonesia untuk nilai enum yang tampil di UI.
abstract final class EnumLabels {
  static String gender(Gender value) => switch (value) {
    Gender.male => 'Laki-laki',
    Gender.female => 'Perempuan',
  };

  static String employmentStatus(EmploymentStatus value) => switch (value) {
    EmploymentStatus.permanent => 'Tetap',
    EmploymentStatus.contract => 'Kontrak',
    EmploymentStatus.probation => 'Percobaan',
    EmploymentStatus.daily => 'Harian',
  };

  static String ptkp(PtkpStatus value) => switch (value) {
    PtkpStatus.tk0 => 'TK/0',
    PtkpStatus.tk1 => 'TK/1',
    PtkpStatus.tk2 => 'TK/2',
    PtkpStatus.tk3 => 'TK/3',
    PtkpStatus.k0 => 'K/0',
    PtkpStatus.k1 => 'K/1',
    PtkpStatus.k2 => 'K/2',
    PtkpStatus.k3 => 'K/3',
  };

  static String componentType(ComponentType value) => switch (value) {
    ComponentType.earning => 'Tunjangan',
    ComponentType.deduction => 'Potongan',
  };

  static String calcType(ComponentCalcType value) => switch (value) {
    ComponentCalcType.fixed => 'Nominal tetap',
    ComponentCalcType.percentOfBase => 'Persen gaji pokok',
  };

  static String loanStatus(LoanStatus value) => switch (value) {
    LoanStatus.active => 'Aktif',
    LoanStatus.paidOff => 'Lunas',
    LoanStatus.cancelled => 'Dibatalkan',
  };
}
