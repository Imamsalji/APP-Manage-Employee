import '../../../../core/utils/money.dart';
import 'payroll_input.dart';

class BpjsResult {
  const BpjsResult({required this.employeeTotal, required this.employerTotal});

  final int employeeTotal;
  final int employerTotal;
}

/// Kalkulator BPJS (Dart murni). Tarif/cap berasal dari config (BR-10).
class BpjsCalculator {
  const BpjsCalculator();

  BpjsResult calculate({
    required int baseForBpjs,
    required List<BpjsConfigInput> configs,
    required bool includeKesehatan,
    required bool includeKetenagakerjaan,
  }) {
    var employee = 0;
    var employer = 0;

    for (final config in configs) {
      final isKesehatan = config.code == 'KESEHATAN';
      final isKetenagakerjaan = const {
        'JHT',
        'JP',
        'JKK',
        'JKM',
      }.contains(config.code);
      if (isKesehatan && !includeKesehatan) {
        continue;
      }
      if (isKetenagakerjaan && !includeKetenagakerjaan) {
        continue;
      }
      // Skip unknown code when neither flag applies.
      if (!isKesehatan && !isKetenagakerjaan) {
        continue;
      }

      final cappedBase =
          (config.salaryCap > 0 && baseForBpjs > config.salaryCap)
          ? config.salaryCap
          : baseForBpjs;
      employee += Money.percentBp(cappedBase, config.employeeRateBp);
      employer += Money.percentBp(cappedBase, config.employerRateBp);
    }

    return BpjsResult(employeeTotal: employee, employerTotal: employer);
  }
}
