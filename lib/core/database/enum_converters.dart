import 'package:drift/drift.dart';

import '../constants/enums.dart';

/// Menyimpan enum sebagai teks yang persis mengikuti dokumen 03,
/// bukan nama identifier Dart (yang bisa camelCase).
abstract class DbEnumConverter<T extends Enum>
    extends TypeConverter<T, String> {
  const DbEnumConverter(this.toDb);

  final Map<T, String> toDb;

  @override
  T fromSql(String fromDb) {
    for (final entry in toDb.entries) {
      if (entry.value == fromDb) {
        return entry.key;
      }
    }
    throw ArgumentError.value(fromDb, 'fromDb', 'Nilai enum tidak dikenal');
  }

  @override
  String toSql(T value) => toDb[value]!;
}

final class PtkpStatusConverter extends DbEnumConverter<PtkpStatus> {
  const PtkpStatusConverter()
    : super(const {
        PtkpStatus.tk0: 'TK0',
        PtkpStatus.tk1: 'TK1',
        PtkpStatus.tk2: 'TK2',
        PtkpStatus.tk3: 'TK3',
        PtkpStatus.k0: 'K0',
        PtkpStatus.k1: 'K1',
        PtkpStatus.k2: 'K2',
        PtkpStatus.k3: 'K3',
      });
}

final class LoanStatusConverter extends DbEnumConverter<LoanStatus> {
  const LoanStatusConverter()
    : super(const {
        LoanStatus.active: 'active',
        LoanStatus.paidOff: 'paid_off',
        LoanStatus.cancelled: 'cancelled',
      });
}

final class PayslipItemKindConverter extends DbEnumConverter<PayslipItemKind> {
  const PayslipItemKindConverter()
    : super(const {
        PayslipItemKind.basic: 'basic',
        PayslipItemKind.allowance: 'allowance',
        PayslipItemKind.overtime: 'overtime',
        PayslipItemKind.bonus: 'bonus',
        PayslipItemKind.absenceDeduction: 'absence_deduction',
        PayslipItemKind.bpjsEmployee: 'bpjs_employee',
        PayslipItemKind.bpjsEmployer: 'bpjs_employer',
        PayslipItemKind.tax: 'tax',
        PayslipItemKind.loan: 'loan',
        PayslipItemKind.otherDeduction: 'other_deduction',
        PayslipItemKind.adjustment: 'adjustment',
      });
}
