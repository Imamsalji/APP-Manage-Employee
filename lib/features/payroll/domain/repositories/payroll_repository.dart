import '../../../../core/errors/result.dart';
import '../entities/export_models.dart';
import '../entities/payroll_period.dart';
import '../entities/payslip.dart';
import '../entities/payslip_item.dart';

class PayslipDetail {
  const PayslipDetail({required this.payslip, required this.items});

  final Payslip payslip;
  final List<PayslipItem> items;
}

class GeneratedSlip {
  const GeneratedSlip({
    required this.payslip,
    required this.items,
    this.loanId,
    this.loanInstallmentAmount = 0,
  });

  final Payslip payslip;
  final List<PayslipItem> items;
  final int? loanId;
  final int loanInstallmentAmount;
}

abstract interface class PayrollRepository {
  Future<Result<PayrollPeriod?>> getPeriodByYearMonth({
    required int year,
    required int month,
  });

  Future<Result<PayrollPeriod>> getPeriodById(int id);

  Future<Result<List<PayrollPeriod>>> listPeriods();

  Future<Result<int>> createPeriod(PayrollPeriod period);

  Future<Result<List<Payslip>>> getSlipsByPeriod(int periodId);

  Future<Result<PayslipDetail>> getSlipDetail(int payslipId);

  Future<Result<List<PayrollExportRow>>> getExportRows(int periodId);

  /// Mengganti slip periode (idempoten) dalam satu transaksi DB.
  Future<Result<void>> replacePeriodSlips({
    required int periodId,
    required List<GeneratedSlip> slips,
  });

  Future<Result<void>> markPeriodCalculated({
    required int periodId,
    required int totalGross,
    required int totalNet,
    required int employeeCount,
  });

  Future<Result<void>> approvePeriod({
    required int periodId,
    required int actorUserId,
    required String reason,
  });

  Future<Result<void>> markPeriodPaid({
    required int periodId,
    required int actorUserId,
  });
}
