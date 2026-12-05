import 'package:drift/drift.dart';

import '../../../../core/constants/enums.dart';
import '../../../../core/database/app_database.dart' as database;
import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/logger.dart';
import '../../domain/entities/export_models.dart';
import '../../domain/entities/payroll_period.dart';
import '../../domain/entities/payslip.dart';
import '../../domain/entities/payslip_item.dart';
import '../../domain/repositories/payroll_period_repository.dart';
import '../../domain/repositories/payroll_repository.dart';

class DriftPayrollRepository
    implements PayrollRepository, PayrollPeriodRepository {
  DriftPayrollRepository(this._db);

  final database.AppDatabase _db;

  @override
  Future<Result<PayrollPeriod?>> getByYearMonth({
    required int year,
    required int month,
  }) {
    return getPeriodByYearMonth(year: year, month: month);
  }

  @override
  Future<Result<PayrollPeriod?>> getPeriodByYearMonth({
    required int year,
    required int month,
  }) async {
    try {
      final row =
          await (_db.select(_db.payrollPeriods)
                ..where((tbl) => tbl.year.equals(year))
                ..where((tbl) => tbl.month.equals(month)))
              .getSingleOrNull();
      return Success(row == null ? null : _toPeriod(row));
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal memuat periode payroll',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(
        AppException.database('Gagal memuat periode payroll.'),
      );
    }
  }

  @override
  Future<Result<PayrollPeriod>> getPeriodById(int id) async {
    try {
      final row = await (_db.select(
        _db.payrollPeriods,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) {
        return const Failure(
          AppException.notFound('Periode payroll tidak ditemukan.'),
        );
      }
      return Success(_toPeriod(row));
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal memuat periode payroll',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(
        AppException.database('Gagal memuat periode payroll.'),
      );
    }
  }

  @override
  Future<Result<List<PayrollPeriod>>> listPeriods() async {
    try {
      final rows = await (_db.select(_db.payrollPeriods)
            ..orderBy([
              (t) => OrderingTerm.desc(t.year),
              (t) => OrderingTerm.desc(t.month),
            ]))
          .get();
      return Success(rows.map(_toPeriod).toList());
    } catch (error, stackTrace) {
      Logger.error('Gagal memuat daftar periode', error: error, stackTrace: stackTrace);
      return const Failure(AppException.database('Gagal memuat daftar periode payroll.'));
    }
  }

  @override
  Future<Result<int>> createPeriod(PayrollPeriod period) async {
    if (period.month < 1 || period.month > 12) {
      return const Failure(
        AppException.validation('Bulan periode tidak valid.'),
      );
    }
    if (period.workDays <= 0) {
      return const Failure(
        AppException.validation('Hari kerja harus lebih dari nol.'),
      );
    }
    try {
      final id = await _db
          .into(_db.payrollPeriods)
          .insert(
            database.PayrollPeriodsCompanion.insert(
              year: period.year,
              month: period.month,
              startDate: period.startDate,
              endDate: period.endDate,
              workDays: period.workDays,
              status: Value(period.status),
            ),
          );
      return Success(id);
    } on Exception catch (error) {
      final msg = error.toString();
      if (msg.contains('UNIQUE constraint failed')) {
        return const Failure(
          AppException.validation('Periode payroll untuk bulan ini sudah ada.'),
        );
      }
      Logger.error('Gagal membuat periode payroll', error: error);
      return const Failure(
        AppException.database('Gagal membuat periode payroll.'),
      );
    }
  }

  @override
  Future<Result<List<Payslip>>> getSlipsByPeriod(int periodId) async {
    try {
      final rows =
          await (_db.select(_db.payslips)
                ..where((t) => t.periodId.equals(periodId))
                ..orderBy([(t) => OrderingTerm.asc(t.employeeNameSnapshot)]))
              .get();
      return Success(rows.map(_toSlip).toList());
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal memuat slip gaji',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(AppException.database('Gagal memuat slip gaji.'));
    }
  }

  @override
  Future<Result<PayslipDetail>> getSlipDetail(int payslipId) async {
    try {
      final row = await (_db.select(
        _db.payslips,
      )..where((t) => t.id.equals(payslipId))).getSingleOrNull();
      if (row == null) {
        return const Failure(
          AppException.notFound('Slip gaji tidak ditemukan.'),
        );
      }
      final items =
          await (_db.select(_db.payslipItems)
                ..where((t) => t.payslipId.equals(payslipId))
                ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
              .get();
      return Success(
        PayslipDetail(
          payslip: _toSlip(row),
          items: items.map(_toItem).toList(),
        ),
      );
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal memuat detail slip',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(
        AppException.database('Gagal memuat detail slip gaji.'),
      );
    }
  }

  @override
  Future<Result<List<PayrollExportRow>>> getExportRows(int periodId) async {
    try {
      final query = _db.select(_db.payslips).join([
        innerJoin(_db.employees, _db.employees.id.equalsExp(_db.payslips.employeeId)),
      ])
        ..where(_db.payslips.periodId.equals(periodId))
        ..orderBy([OrderingTerm.asc(_db.payslips.employeeNameSnapshot)]);
      final rows = await query.get();
      return Success(rows.map((row) {
        final slip = row.readTable(_db.payslips);
        final emp = row.readTable(_db.employees);
        return PayrollExportRow(
          employeeCode: slip.employeeCodeSnapshot,
          employeeName: slip.employeeNameSnapshot,
          department: slip.departmentSnapshot,
          position: slip.positionSnapshot,
          bankName: emp.bankName,
          bankAccountNo: emp.bankAccountNo,
          bankAccountName: emp.bankAccountName,
          grossIncome: slip.grossIncome,
          totalDeductions: slip.totalDeductions,
          netPay: slip.netPay,
        );
      }).toList());
    } catch (error, stackTrace) {
      Logger.error('Gagal memuat data ekspor', error: error, stackTrace: stackTrace);
      return const Failure(AppException.database('Gagal memuat data ekspor payroll.'));
    }
  }

  @override
  Future<Result<void>> replacePeriodSlips({
    required int periodId,
    required List<GeneratedSlip> slips,
  }) async {
    try {
      await _db.transaction(() async {
        final period = await (_db.select(
          _db.payrollPeriods,
        )..where((t) => t.id.equals(periodId))).getSingle();
        _ensureMutableStatus(period.status);

        // Idempoten: hapus slip lama (items cascade) dan cicilan kasbon periode ini.
        final oldSlips = await (_db.select(
          _db.payslips,
        )..where((t) => t.periodId.equals(periodId))).get();
        final oldSlipIds = oldSlips.map((e) => e.id).toList();
        if (oldSlipIds.isNotEmpty) {
          await (_db.delete(
            _db.payslipItems,
          )..where((t) => t.payslipId.isIn(oldSlipIds))).go();
          await (_db.delete(
            _db.payslips,
          )..where((t) => t.periodId.equals(periodId))).go();
        }

        final oldInstallments = await (_db.select(
          _db.loanInstallments,
        )..where((t) => t.periodId.equals(periodId))).get();
        final affectedLoanIds = <int>{
          for (final row in oldInstallments) row.loanId,
        };
        await (_db.delete(
          _db.loanInstallments,
        )..where((t) => t.periodId.equals(periodId))).go();

        var totalGross = 0;
        var totalNet = 0;
        for (final generated in slips) {
          final slip = generated.payslip;
          final slipId = await _db
              .into(_db.payslips)
              .insert(
                database.PayslipsCompanion.insert(
                  periodId: periodId,
                  employeeId: slip.employeeId,
                  baseSalarySnapshot: slip.baseSalarySnapshot,
                  grossIncome: slip.grossIncome,
                  totalEarnings: slip.totalEarnings,
                  totalDeductions: slip.totalDeductions,
                  bpjsEmployee: slip.bpjsEmployee,
                  bpjsEmployer: slip.bpjsEmployer,
                  taxAmount: slip.taxAmount,
                  netPay: slip.netPay,
                  employeeNameSnapshot: slip.employeeNameSnapshot,
                  employeeCodeSnapshot: slip.employeeCodeSnapshot,
                  departmentSnapshot: slip.departmentSnapshot,
                  positionSnapshot: slip.positionSnapshot,
                  ptkpSnapshot: slip.ptkpSnapshot,
                  hasWarning: Value(slip.hasWarning),
                ),
              );
          if (generated.items.isNotEmpty) {
            await _db.batch((batch) {
              batch.insertAll(
                _db.payslipItems,
                generated.items
                    .map(
                      (item) => database.PayslipItemsCompanion.insert(
                        payslipId: slipId,
                        kind: item.kind,
                        label: item.label,
                        amount: item.amount,
                        sortOrder: item.sortOrder,
                        componentId: Value(item.componentId),
                      ),
                    )
                    .toList(),
              );
            });
          }

          if (generated.loanId != null && generated.loanInstallmentAmount > 0) {
            affectedLoanIds.add(generated.loanId!);
            await _db
                .into(_db.loanInstallments)
                .insert(
                  database.LoanInstallmentsCompanion.insert(
                    loanId: generated.loanId!,
                    periodId: periodId,
                    amount: generated.loanInstallmentAmount,
                    paidAt: const Value(null),
                  ),
                );
          }

          totalGross += slip.grossIncome;
          totalNet += slip.netPay;
        }

        // Recompute remaining balance for affected loans (idempoten).
        for (final loanId in affectedLoanIds) {
          await _recomputeLoanBalance(loanId);
        }

        await (_db.update(
          _db.payrollPeriods,
        )..where((t) => t.id.equals(periodId))).write(
          database.PayrollPeriodsCompanion(
            status: const Value(PeriodStatus.calculated),
            totalGross: Value(totalGross),
            totalNet: Value(totalNet),
            employeeCount: Value(slips.length),
            updatedAt: Value(DateTime.now().toUtc().millisecondsSinceEpoch),
          ),
        );
      });
      return const Success<void>(null);
    } on AppException catch (error) {
      return Failure(error);
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal generate payroll',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(
        AppException.database(
          'Gagal menyimpan hasil payroll. Perubahan dibatalkan.',
        ),
      );
    }
  }

  Future<void> _recomputeLoanBalance(int loanId) async {
    final loan = await (_db.select(
      _db.loans,
    )..where((t) => t.id.equals(loanId))).getSingle();
    final rows = await (_db.select(
      _db.loanInstallments,
    )..where((t) => t.loanId.equals(loanId))).get();
    var deducted = 0;
    for (final row in rows) {
      deducted += row.amount;
    }
    final remaining = loan.principal - deducted;
    final clamped = remaining < 0 ? 0 : remaining;
    await (_db.update(_db.loans)..where((t) => t.id.equals(loanId))).write(
      database.LoansCompanion(
        remainingBalance: Value(clamped),
        status: Value(clamped == 0 ? LoanStatus.paidOff : LoanStatus.active),
        updatedAt: Value(DateTime.now().toUtc().millisecondsSinceEpoch),
      ),
    );
  }

  @override
  Future<Result<void>> markPeriodCalculated({
    required int periodId,
    required int totalGross,
    required int totalNet,
    required int employeeCount,
  }) async {
    // Status update is handled inside replacePeriodSlips transaction.
    return const Success<void>(null);
  }

  @override
  Future<Result<void>> approvePeriod({
    required int periodId,
    required int actorUserId,
    required String reason,
  }) async {
    try {
      await _db.transaction(() async {
        final period = await (_db.select(
          _db.payrollPeriods,
        )..where((t) => t.id.equals(periodId))).getSingle();
        if (period.status != PeriodStatus.calculated) {
          throw const AppException.validation(
            'Hanya periode CALCULATED yang dapat di-approve.',
          );
        }
        final now = DateTime.now();
        await (_db.update(
          _db.payrollPeriods,
        )..where((t) => t.id.equals(periodId))).write(
          database.PayrollPeriodsCompanion(
            status: const Value(PeriodStatus.approved),
            approvedBy: Value(actorUserId),
            approvedAt: Value(now),
            updatedAt: Value(now.toUtc().millisecondsSinceEpoch),
          ),
        );
        // Kunci cicilan kasbon periode ini.
        await (_db.update(_db.loanInstallments)
              ..where((t) => t.periodId.equals(periodId)))
            .write(database.LoanInstallmentsCompanion(paidAt: Value(now)));
        await _db
            .into(_db.auditLogs)
            .insert(
              database.AuditLogsCompanion.insert(
                userId: actorUserId,
                action: AuditAction.approve,
                entityType: 'payroll_period',
                entityId: periodId,
                detail: Value(
                  reason.trim().isEmpty
                      ? 'Approve payroll period'
                      : reason.trim(),
                ),
              ),
            );
      });
      return const Success<void>(null);
    } on AppException catch (error) {
      return Failure(error);
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal approve payroll',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(
        AppException.database('Gagal approve periode payroll.'),
      );
    }
  }

  @override
  Future<Result<void>> markPeriodPaid({
    required int periodId,
    required int actorUserId,
  }) async {
    try {
      await _db.transaction(() async {
        final period = await (_db.select(
          _db.payrollPeriods,
        )..where((t) => t.id.equals(periodId))).getSingle();
        if (period.status != PeriodStatus.approved) {
          throw const AppException.validation(
            'Hanya periode APPROVED yang dapat ditandai dibayar.',
          );
        }
        final now = DateTime.now();
        await (_db.update(
          _db.payrollPeriods,
        )..where((t) => t.id.equals(periodId))).write(
          database.PayrollPeriodsCompanion(
            status: const Value(PeriodStatus.paid),
            paidAt: Value(now),
            updatedAt: Value(now.toUtc().millisecondsSinceEpoch),
          ),
        );
        await _db
            .into(_db.auditLogs)
            .insert(
              database.AuditLogsCompanion.insert(
                userId: actorUserId,
                action: AuditAction.pay,
                entityType: 'payroll_period',
                entityId: periodId,
                detail: const Value('Mark payroll period as paid'),
              ),
            );
      });
      return const Success<void>(null);
    } on AppException catch (error) {
      return Failure(error);
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal menandai payroll dibayar',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(
        AppException.database('Gagal menandai periode dibayar.'),
      );
    }
  }

  void _ensureMutableStatus(PeriodStatus status) {
    if (status == PeriodStatus.approved || status == PeriodStatus.paid) {
      throw const AppException.locked(
        'Periode payroll sudah dikunci. Data tidak dapat diubah.',
      );
    }
  }

  PayrollPeriod _toPeriod(database.PayrollPeriod row) {
    return PayrollPeriod(
      id: row.id,
      year: row.year,
      month: row.month,
      startDate: row.startDate,
      endDate: row.endDate,
      workDays: row.workDays,
      status: row.status,
    );
  }

  Payslip _toSlip(database.Payslip row) {
    return Payslip(
      id: row.id,
      periodId: row.periodId,
      employeeId: row.employeeId,
      baseSalarySnapshot: row.baseSalarySnapshot,
      grossIncome: row.grossIncome,
      totalEarnings: row.totalEarnings,
      totalDeductions: row.totalDeductions,
      bpjsEmployee: row.bpjsEmployee,
      bpjsEmployer: row.bpjsEmployer,
      taxAmount: row.taxAmount,
      netPay: row.netPay,
      employeeNameSnapshot: row.employeeNameSnapshot,
      employeeCodeSnapshot: row.employeeCodeSnapshot,
      departmentSnapshot: row.departmentSnapshot,
      positionSnapshot: row.positionSnapshot,
      ptkpSnapshot: row.ptkpSnapshot,
      hasWarning: row.hasWarning,
    );
  }

  PayslipItem _toItem(database.PayslipItem row) {
    return PayslipItem(
      id: row.id,
      payslipId: row.payslipId,
      kind: row.kind,
      label: row.label,
      amount: row.amount,
      sortOrder: row.sortOrder,
      componentId: row.componentId,
    );
  }
}
