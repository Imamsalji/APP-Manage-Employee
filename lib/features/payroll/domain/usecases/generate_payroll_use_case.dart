import 'dart:async';
import 'dart:isolate';

import 'package:drift/drift.dart';

import '../../../../core/constants/enums.dart';
import '../../../../core/database/app_database.dart' as database;
import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/logger.dart';
import '../../../../core/utils/money.dart';
import '../guards/period_guard.dart';
import '../../../auth/domain/services/permission_guard.dart';
import '../../../component/data/repositories/drift_employee_component_repository.dart';
import '../../../component/data/repositories/drift_salary_component_repository.dart';
import '../../../component/domain/entities/employee_component_assignment.dart';
import '../../../component/domain/entities/salary_component.dart';
import '../../../component/domain/usecases/resolve_employee_components.dart';
import '../engine/payroll_engine.dart';
import '../engine/payroll_input.dart';
import '../engine/payroll_result.dart';
import '../entities/payroll_generation_input.dart';
import '../entities/payroll_period.dart';
import '../entities/payroll_progress.dart';
import '../entities/payslip.dart';
import '../entities/payslip_item.dart';
import '../repositories/payroll_repository.dart';

class _CalculationPayload {
  const _CalculationPayload({required this.items, required this.periodId});
  final List<PayrollComputationItem> items;
  final int periodId;
}

typedef PayrollProgressCallback = void Function(PayrollProgress progress);

/// Generate payroll untuk satu periode (FR-PAY-02/03).
class GeneratePayrollUseCase {
  GeneratePayrollUseCase(this._db, this._repository, {PeriodGuard? periodGuard, PermissionGuard? permissionGuard})
      : _periodGuard = periodGuard ?? const PeriodGuard(),
        _permissionGuard = permissionGuard ?? const PermissionGuard();

  final database.AppDatabase _db;
  final PayrollRepository _repository;
  final PeriodGuard _periodGuard;
  final PermissionGuard _permissionGuard;

  /// Emit progress sebagai Stream (FR-PAY-02).
  Stream<PayrollProgress> executeAsStream({required int periodId, required UserRole actorRole}) {
    late final StreamController<PayrollProgress> controller;
    controller = StreamController<PayrollProgress>(
      onListen: () async {
        await execute(periodId: periodId, actorRole: actorRole, onProgress: controller.add);
        await controller.close();
      },
    );
    return controller.stream;
  }

  Future<Result<void>> execute({
    required int periodId,
    required UserRole actorRole,
    PayrollProgressCallback? onProgress,
  }) async {
    if (!_permissionGuard.can(actorRole, AppAction.generatePayroll)) {
      return Failure(AppException.forbidden(_permissionGuard.denyMessage(AppAction.generatePayroll)));
    }
    try {
      final periodResult = await _repository.getPeriodById(periodId);
      final PayrollPeriod period;
      switch (periodResult) {
        case Failure<PayrollPeriod>(:final error):
          return Failure<void>(error);
        case Success<PayrollPeriod>(:final value):
          period = value;
      }
      final guard = _periodGuard.ensureEditable(period);
      if (guard is Failure<void>) {
        return Failure<void>(guard.error);
      }

      onProgress?.call(
        const PayrollProgress(
          processed: 0,
          total: 0,
          message: 'Menyiapkan data...',
        ),
      );

      final configs = await _loadConfigs();
      final items = <PayrollComputationItem>[];
      const chunk = 200;
      var offset = 0;
      while (true) {
        final employees = await _loadActiveEmployees(
          limit: chunk,
          offset: offset,
        );
        if (employees.isEmpty) {
          break;
        }
        for (final emp in employees) {
          items.add(await _buildItem(emp, period, configs));
        }
        offset += employees.length;
        onProgress?.call(
          PayrollProgress(
            processed: 0,
            total: items.length,
            message: 'Mengumpulkan data karyawan (${items.length})...',
          ),
        );
        if (employees.length < chunk) {
          break;
        }
      }

      onProgress?.call(
        PayrollProgress(
          processed: 0,
          total: items.length,
          message: 'Menghitung gaji...',
        ),
      );

      final slips = await Isolate.run<List<GeneratedSlip>>(
        () => _calculate(_CalculationPayload(items: items, periodId: periodId)),
      );

      onProgress?.call(
        PayrollProgress(
          processed: items.length,
          total: items.length,
          message: 'Menyimpan hasil...',
        ),
      );

      return await _repository.replacePeriodSlips(
        periodId: periodId,
        slips: slips,
      );
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal generate payroll',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(AppException.database('Gagal menghitung payroll.'));
    }
  }

  static List<GeneratedSlip> _calculate(_CalculationPayload payload) {
    const engine = PayrollEngine();
    final result = <GeneratedSlip>[];
    for (final item in payload.items) {
      final calc = engine.calculate(item.input);
      result.add(_toGeneratedSlip(payload.periodId, item, calc));
    }
    return result;
  }

  static GeneratedSlip _toGeneratedSlip(
    int periodId,
    PayrollComputationItem item,
    PayrollResult calc,
  ) {
    final s = item.source;
    final payslip = Payslip(
      periodId: periodId,
      employeeId: s.employeeId,
      baseSalarySnapshot: s.baseSalary,
      grossIncome: calc.grossSalary,
      totalEarnings: calc.totalEarnings,
      totalDeductions: calc.totalDeductions,
      bpjsEmployee: calc.bpjsEmployee,
      bpjsEmployer: calc.bpjsEmployer,
      taxAmount: calc.taxAmount,
      netPay: calc.netSalary,
      employeeNameSnapshot: s.fullName,
      employeeCodeSnapshot: s.employeeCode,
      departmentSnapshot: s.departmentName,
      positionSnapshot: s.positionName,
      ptkpSnapshot: s.ptkpStatus,
      hasWarning: calc.hasWarning,
    );

    final items = <PayslipItem>[
      PayslipItem(
        kind: PayslipItemKind.basic,
        label: 'Gaji Pokok',
        amount: calc.proratedBaseSalary,
        sortOrder: 1,
      ),
      if (calc.totalAllowances != 0)
        PayslipItem(
          kind: PayslipItemKind.allowance,
          label: 'Total Tunjangan',
          amount: calc.totalAllowances,
          sortOrder: 2,
        ),
      if (calc.overtimeAmount != 0)
        PayslipItem(
          kind: PayslipItemKind.overtime,
          label: 'Lembur',
          amount: calc.overtimeAmount,
          sortOrder: 3,
        ),
      if (calc.absenceDeduction != 0)
        PayslipItem(
          kind: PayslipItemKind.absenceDeduction,
          label: 'Potongan Alpa',
          amount: -calc.absenceDeduction,
          sortOrder: 10,
        ),
      if (calc.bpjsEmployee != 0)
        PayslipItem(
          kind: PayslipItemKind.bpjsEmployee,
          label: 'BPJS Karyawan',
          amount: -calc.bpjsEmployee,
          sortOrder: 11,
        ),
      if (calc.taxAmount != 0)
        PayslipItem(
          kind: PayslipItemKind.tax,
          label: 'PPh21',
          amount: -calc.taxAmount,
          sortOrder: 12,
        ),
      if (calc.otherDeductions != 0)
        PayslipItem(
          kind: PayslipItemKind.otherDeduction,
          label: 'Potongan Lain',
          amount: -calc.otherDeductions,
          sortOrder: 13,
        ),
      if (calc.loanDeduction != 0)
        PayslipItem(
          kind: PayslipItemKind.loan,
          label: 'Cicilan Kasbon',
          amount: -calc.loanDeduction,
          sortOrder: 14,
        ),
    ];

    return GeneratedSlip(
      payslip: payslip,
      items: items,
      loanId: item.loanId,
      loanInstallmentAmount: calc.loanDeduction,
    );
  }

  Future<_Configs> _loadConfigs() async {
    final bpjsRows = await _db.select(_db.bpjsConfigs).get();
    final bpjs = bpjsRows
        .map(
          (r) => BpjsConfigInput(
            code: r.code,
            employeeRateBp: r.employeeRateBp,
            employerRateBp: r.employerRateBp,
            salaryCap: r.salaryCap,
          ),
        )
        .toList();
    final settings = await _db.select(_db.appSettings).get();
    TaxMode taxMode = TaxMode.none;
    var overtimeDivisor = 173;
    var overtimeMultiplierBp = 15000;
    for (final s in settings) {
      if (s.key == 'tax_mode') {
        taxMode = switch (s.value) {
          'ter' => TaxMode.ter,
          'manual' => TaxMode.manual,
          _ => TaxMode.none,
        };
      } else if (s.key == 'overtime_divisor') {
        overtimeDivisor = int.tryParse(s.value) ?? overtimeDivisor;
      } else if (s.key == 'overtime_multiplier_bp') {
        overtimeMultiplierBp = int.tryParse(s.value) ?? overtimeMultiplierBp;
      }
    }
    return _Configs(
      bpjs: bpjs,
      taxMode: taxMode,
      overtimeDivisor: overtimeDivisor,
      overtimeMultiplierBp: overtimeMultiplierBp,
    );
  }

  Future<List<EmployeePayrollSource>> _loadActiveEmployees({
    required int limit,
    required int offset,
  }) async {
    final query = _db.select(_db.employees).join([
      innerJoin(
        _db.departments,
        _db.departments.id.equalsExp(_db.employees.departmentId),
      ),
      innerJoin(
        _db.positions,
        _db.positions.id.equalsExp(_db.employees.positionId),
      ),
    ])..where(_db.employees.isActive.equals(true))
    ..orderBy([OrderingTerm.asc(_db.employees.id)])
    ..limit(limit, offset: offset);
    final rows = await query.get();
    return rows.map((row) {
      final e = row.readTable(_db.employees);
      final d = row.readTable(_db.departments);
      final p = row.readTable(_db.positions);
      return EmployeePayrollSource(
        employeeId: e.id,
        employeeCode: e.employeeCode,
        fullName: e.fullName,
        departmentName: d.name,
        positionName: p.name,
        ptkpStatus: e.ptkpStatus,
        baseSalary: e.baseSalary,
      );
    }).toList();
  }

  Future<PayrollComputationItem> _buildItem(
    EmployeePayrollSource source,
    PayrollPeriod period,
    _Configs configs,
  ) async {
    final year = period.year;
    final month = period.month;
    final periodDate = DateTime(year, month);

    final compRepo = DriftSalaryComponentRepository(_db);
    final empCompRepo = DriftEmployeeComponentRepository(_db);
    final componentsResult = await compRepo.getPage(limit: 500, offset: 0, isActive: true);
    final assignmentsResult = await empCompRepo.getByEmployee(employeeId: source.employeeId);
    final components = switch (componentsResult) {
      Success(:final value) => value,
      Failure() => const <SalaryComponent>[],
    };
    final assignments = switch (assignmentsResult) {
      Success(:final value) => value,
      Failure() => const <EmployeeComponentAssignment>[],
    };
    final byId = {for (final c in components) c.id: c};
    final enriched = assignments
        .map((a) => a.copyWith(component: byId[a.componentId]))
        .toList();
    final resolved = ResolveEmployeeComponents.resolveAssignments(
      enriched,
      source.baseSalary,
      periodDate,
    );
    final componentInputs = resolved
        .map((r) => ComponentInput(
              code: r.code,
              name: r.name,
              type: r.type,
              amount: r.amount,
              isTaxable: r.isTaxable,
              isBpjsBase: r.isBpjsBase,
            ))
        .toList();

    final attendance = await (_db.select(_db.attendanceSummaries)
          ..where((t) => t.employeeId.equals(source.employeeId))
          ..where((t) => t.year.equals(year))
          ..where((t) => t.month.equals(month)))
        .getSingleOrNull();

    final start = DateTime(year, month);
    final end = DateTime(year, month + 1);
    final overtimeRows = await (_db.select(_db.overtimeEntries)
          ..where((t) => t.employeeId.equals(source.employeeId))
          ..where((t) => t.workDate.isBiggerOrEqualValue(start))
          ..where((t) => t.workDate.isSmallerThanValue(end)))
        .get();
    var overtimeMinutes = 0;
    final hourlyBase = configs.overtimeDivisor <= 0
        ? 0
        : (source.baseSalary + (configs.overtimeDivisor ~/ 2)) ~/
            configs.overtimeDivisor;
    var overtimeRatePerHour =
        Money.percentBp(hourlyBase, configs.overtimeMultiplierBp);
    for (final row in overtimeRows) {
      overtimeMinutes += row.minutes;
      if (row.multiplierBp > 0) {
        final specificRate = Money.percentBp(hourlyBase, row.multiplierBp);
        if (specificRate > overtimeRatePerHour) {
          overtimeRatePerHour = specificRate;
        }
      }
    }

    final adjustments = await (_db.select(_db.payrollAdjustments)
          ..where((t) => t.employeeId.equals(source.employeeId))
          ..where((t) => t.periodId.equals(period.id)))
        .get();
    var adjustmentEarnings = 0;
    var adjustmentDeductions = 0;
    for (final adj in adjustments) {
      if (adj.type == AdjustmentType.earning) {
        adjustmentEarnings += adj.amount;
      } else {
        adjustmentDeductions += adj.amount;
      }
    }

    final loan = await (_db.select(_db.loans)
          ..where((t) => t.employeeId.equals(source.employeeId))
          ..where((t) => t.status.equalsValue(LoanStatus.active))
          ..orderBy([(t) => OrderingTerm.asc(t.startDate)])
          ..limit(1))
        .getSingleOrNull();

    final loanAmount = loan == null
        ? 0
        : (loan.remainingBalance < loan.installmentAmount
              ? loan.remainingBalance
              : loan.installmentAmount);

    final mergedComponents = <ComponentInput>[
      ...componentInputs,
      if (adjustmentEarnings != 0)
        ComponentInput(
          code: 'ADJ_EARN',
          name: 'Penyesuaian Tambahan',
          type: ComponentType.earning,
          amount: adjustmentEarnings,
        ),
      if (adjustmentDeductions != 0)
        ComponentInput(
          code: 'ADJ_DED',
          name: 'Penyesuaian Potongan',
          type: ComponentType.deduction,
          amount: adjustmentDeductions,
        ),
    ];

    final input = PayrollInput(
      employeeId: source.employeeId,
      baseSalary: source.baseSalary,
      workDays: period.workDays,
      absentDays: attendance?.absentDays ?? 0,
      overtimeMinutes: overtimeMinutes,
      overtimeRatePerHour: overtimeRatePerHour,
      components: mergedComponents,
      bpjsConfigs: configs.bpjs,
      includeBpjsKesehatan: true,
      includeBpjsKetenagakerjaan: true,
      taxMode: configs.taxMode,
      loanInstallment: loanAmount,
    );

    return PayrollComputationItem(
      source: source,
      input: input,
      loanId: loan?.id,
      loanInstallmentAmount: loanAmount,
    );
  }
}

class _Configs {
  const _Configs({
    required this.bpjs,
    required this.taxMode,
    required this.overtimeDivisor,
    required this.overtimeMultiplierBp,
  });
  final List<BpjsConfigInput> bpjs;
  final TaxMode taxMode;
  final int overtimeDivisor;
  final int overtimeMultiplierBp;
}
